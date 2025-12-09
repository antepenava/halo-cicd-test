-- liquibase formatted sql
-- changeset HALO:1764329069862 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_process_gant.sql
-- sqlcl_snapshot src/database/halo/views/view_process_gant.sql:null:6f394f9ff72a070db020b2a83fc2c382d60ca066:create

create or replace force editionable view halo.view_process_gant (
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
            master_duedate,
            created,
            wf_id,
            wf_task_sortorder sortorder,
            master_id,
            master_id
            || '-'
            || wf_task_id     task_id,
            wf_task_id,
            task_dynamic_days,
            wf_task_name      wf_task_name
        from
            (
                select
                    gm.master_title,
                    gm.master_duedate,
                    trunc(gm.master_createtime) created,
                    gt.wf_task_sortorder,
                    gt.wf_id,
                    gm.master_id,
                    gom_wf_dynamic_task_duedate(
                        p_wf_task_id              => gt.wf_task_id,
                        p_wf_process_record_id    => gm.master_id,
                        p_process_record_revision => gm.revision
                    )                           task_dynamic_days,
                    gt.wf_task_name,
                    gt.wf_task_description,
                    gt.wf_task_id,
                    gt.wf_task_type
                from
                    gom_process_master gm
                    left join gom_wf_tasks       gt on gt.wf_id = gm.master_wf_id
                where
                    gm.current_revision = 1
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
        b.master_duedate,
        b.task_dynamic_days,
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

