-- liquibase formatted sql
-- changeset HALO:1764329069988 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_process_gant_scheduled.sql
-- sqlcl_snapshot src/database/halo/views/view_process_gant_scheduled.sql:null:88f1397b1e88eaf46b2858135f71dae8b119b9af:create

create or replace force editionable view halo.view_process_gant_scheduled (
    master_title,
    wf_id,
    created,
    master_id,
    sortorder,
    task_id,
    wf_task_name,
    master_duedate,
    task_dynamic_days,
    startdate,
    duedate
) as
    with base as (
        select
            master_title,
            created,
            wf_id,
            wf_task_sortorder sortorder,
            master_id,
            master_id
            || '-'
            || wf_task_id     task_id,
            wf_task_id,
            null              master_duedate,
            task_dynamic_days,
            wf_task_name      wf_task_name
        from
            (
                select
                    gpm.master_title,
                    gs.schedule_instance_date       created,
                    gt.wf_task_sortorder,
                    nvl(gt.wf_id, gpm.master_wf_id) wf_id,
                    gpm.master_id,
                    (
                        select
                            sum(nvl(wf_task_daysallocated, 0))
                        from
                                 gom_wf gw
                            join gom_wf_tasks gwt on gwt.wf_id = gw.wf_id
                        where
                            gw.wf_id in (
                                select
                                    wf_id
                                from
                                    gom_wf_tasks
                                where
                                    wf_task_id = gt.wf_task_id
                            )
                    )                               task_dynamic_days,
                    gt.wf_task_name,
                    gt.wf_task_description,
                    gt.wf_task_id,
                    gt.wf_task_type
                from
                    gom_schedule_instances gs
                    left join gom_process_master     gpm on gpm.master_id = gs.schedule_process_record_fixed
                                                        and gpm.current_revision = 1
                    left join gom_wf_tasks           gt on gt.wf_id = gs.schedule_instance_wf_id
            )
    )
    select
        b.master_title,
        b.wf_id,
        b.created,
        b.master_id,
        b.sortorder,
        b.task_id,
        case
            when sortorder = 1 then
                master_id
                || ' > '
                || b.wf_task_name
            else
                b.wf_task_name
        end wf_task_name,
        b.task_dynamic_days,
        b.master_duedate,
        b.created + (
            select
                nvl(
                    sum(task_dynamic_days),
                    0
                )
            from
                base
            where
                    master_id = b.master_id
                and sortorder < b.sortorder
        )   startdate,
        b.created + (
            select
                sum(task_dynamic_days)
            from
                base
            where
                    master_id = b.master_id
                and sortorder <= b.sortorder
        )   duedate
    from
        base b
    order by
        master_id asc,
        sortorder asc;

