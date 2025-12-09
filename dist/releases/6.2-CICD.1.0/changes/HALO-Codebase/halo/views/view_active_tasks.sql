-- liquibase formatted sql
-- changeset HALO:1764329022850 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_active_tasks.sql
-- sqlcl_snapshot src/database/halo/views/view_active_tasks.sql:null:4a62e5d11bddd10e26ad8e61691cb3ddf3b8a3e7:create

create or replace force editionable view halo.view_active_tasks (
    wf_task_instance_id,
    wf_task_instance_taskid,
    wf_task_instance_originid,
    wf_task_instance_createtime,
    wf_task_instance_groupid,
    wf_task_processrecordid,
    process_record_revision,
    dueby,
    css_style,
    wf_task_instance_escalateby,
    wf_id,
    wf_name,
    wf_task_name,
    title,
    type,
    prefix,
    master_orgentity,
    assignee,
    creator,
    assignment_date,
    keywords
) as
    with usr as (
        select /*+ MATERIALIZE */
            v('APP_USER') name
        from
            dual
    )
    select
        gom_wf_task_instance.wf_task_instance_id         as wf_task_instance_id,
        gom_wf_task_instance.wf_task_instance_taskid     as wf_task_instance_taskid,
        ter.territories                                  territories,
        gom_wf_task_instance.wf_task_instance_createtime as wf_task_instance_createtime,
        gom_wf_task_instance.wf_task_instance_groupid    as wf_task_instance_groupid,
        gom_wf_task_instance.wf_task_processrecordid     as wf_task_processrecordid,
        gom_wf_task_instance.process_record_revision     as process_record_revision,
        gom_wf_task_instance.wf_task_instance_dueby      as dueby,
        case
            when gom_wf_task_instance.wf_task_instance_dueby >= current_date + 2 then
                ''
            when gom_wf_task_instance.wf_task_instance_dueby > current_date
                 and gom_wf_task_instance.wf_task_instance_dueby < current_date + 2 then
                'class="badge bg-warning"'
            when gom_wf_task_instance.wf_task_instance_dueby < current_date      then
                'class="badge bg-danger"'
            else
                null
        end                                              css_style,
        gom_wf_task_instance.wf_task_instance_escalateby as wf_task_instance_escalateby,
        gom_wf_tasks.wf_id                               as wf_id,
        gom_wf.wf_name                                   as wf_name,
        gom_wf_tasks.wf_task_name                        as wf_task_name,
        gm.master_title                                  as title,
        (
            select
                l.lv_charval1
            from
                gom_lv l
            where
                    l.lv_numval1 = gm.master_type
                and l.lv_numval2 = gm.master_wf_id
                and l.lv_refid = 10
            fetch first row only
        )                                                as type,
        gom_wf.wf_recordprefix                           as prefix,
        gm.master_orgentity_id,
        gm.master_user_id,
        gm.master_created_by                             creator,
        (
            select
                trunc(update_time)
            from
                gom_audit_chars
            where
                gom_audit_chars_id = (
                    select
                        max(gom_audit_chars_id)
                    from
                        gom_audit_chars
                    where
                            process_record_id = gm.master_id
                        and gm.master_user_id is not null
                        and field_label = 'Master Record User ID'
                )
        )                                                assignment_date,
        (
            select
                listagg(keyword, '; ' on overflow truncate)
            from
                gom_process_master_x_keywords k
            where
                    k.master_id = gm.master_id
                and k.context = 'TAG'
        )                                                as keywords
    from
             gom_wf_task_instance gom_wf_task_instance
        join gom_wf_tasks            gom_wf_tasks on gom_wf_task_instance.wf_task_instance_taskid = gom_wf_tasks.wf_task_id
        join gom_wf                  gom_wf on gom_wf_tasks.wf_id = gom_wf.wf_id
        join gom_process_master      gm on gm.master_id = gom_wf_task_instance.wf_task_processrecordid
                                      and gm.revision = gom_wf_task_instance.process_record_revision
        left join view_master_territories ter on ter.master_id = gm.master_id
                                                 and ter.revision = gm.revision
    where
            gm.current_revision = 1
        and gom_wf_task_instance.wf_task_instance_completed != 1
        and ( gm.master_orgentity_id is null
              or gom_user_is_admin() = 1
              or gm.master_orgentity_id in (
            select
                oxo_orgentity_linked_id
            from
                gom_orgentity_x_orgentity
            where
                    oxo_orgentity_id = gom_user_orgentity((
                        select
                            name
                        from
                            usr
                    ))
                and gom_current_prec_revision(oxo_orgentity_id) = oxo_orgentity_revision
        ) )
        and gom_user_task_instance_access(gom_wf_task_instance.wf_task_instance_id,(
            select
                name
            from
                usr
        )) in ( 1, 2 )
    order by
        gom_wf_task_instance.wf_task_instance_dueby asc;

