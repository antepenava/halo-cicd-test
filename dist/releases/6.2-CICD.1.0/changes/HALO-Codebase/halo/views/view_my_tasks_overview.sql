-- liquibase formatted sql
-- changeset HALO:1764329057294 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_my_tasks_overview.sql
-- sqlcl_snapshot src/database/halo/views/view_my_tasks_overview.sql:null:d395a46536eead8fba560bb681ac5db90d5ac133:create

create or replace force editionable view halo.view_my_tasks_overview (
    recordid,
    recordrevision,
    "Re-routed",
    css_style_routed,
    wf_task_name,
    dueby,
    css_style,
    wf_task_instance_id,
    wf_id,
    prefix,
    title,
    master_lastchanged,
    master_user_id,
    master_orgentity_id,
    creator,
    territories,
    "WF NAME",
    priority,
    assigned_to_me,
    assignment_date
) as
    select
        gi.wf_task_processrecordid                             as recordid,
        gi.process_record_revision                             as recordrevision,
        decode(gi.wf_task_instance_routedback, 1, 'Yes', 'No') as "Re-routed",
        null                                                   css_style_routed,
        gt.wf_task_name                                        as wf_task_name,
        gi.wf_task_instance_dueby                              as dueby,
        case
            when trunc(wf_task_instance_dueby) > trunc(current_date) + 2 then
                'data-style="color:green"'
            when trunc(wf_task_instance_dueby) >= trunc(current_date)
                 and trunc(wf_task_instance_dueby) < trunc(current_date) + 2 then
                'class="badge bg-warning"'
            when trunc(wf_task_instance_dueby) < trunc(current_date)     then
                'class="badge bg-danger"'
            else
                null
        end                                                    as css_style,
        gi.wf_task_instance_id                                 as wf_task_instance_id,
        gi.wf_id                                               as wf_id,
        wf.wf_recordprefix                                     as prefix,
        gm.master_title                                        as title,
        gm.master_lastchanged,
        gm.master_user_id,
        gm.master_orgentity_id,
        (
            select
                wf_task_instance_login_user_id
            from
                gom_wf_task_instance first_gi
            where
                first_gi.wf_task_instance_id in (
                    select
                        min(wf_task_instance_id)
                    from
                        gom_wf_task_instance
                    where
                            process_record_revision = gi.process_record_revision
                        and wf_task_processrecordid = gi.wf_task_processrecordid
                )
        )                                                      as creator,
        (
            select
                territories
            from
                view_master_territories
            where
                    master_id = gm.master_id
                and revision = gm.revision
        )                                                      as territories,
        wf.wf_name,
        gm.master_priority                                     as priority,
        case
            when gm.master_user_id = v('APP_USER') then
                'Yes'
            else
                null
        end                                                    as assigned_to_me,
        (
            select
                trunc(ac.update_time)
            from
                gom_audit_chars ac
            where
                ac.gom_audit_chars_id = (
                    select
                        max(ac2.gom_audit_chars_id)
                    from
                        gom_audit_chars ac2
                    where
                            ac2.process_record_id = gm.master_id
                        and gm.master_user_id is not null
                        and ac2.field_label = 'Master Record User ID'
                )
        )                                                      as assignment_date
    from
        gom_wf_task_instance gi,
        gom_wf_tasks         gt,
        gom_wf               wf,
        gom_process_master   gm
    where
            nvl(gm.master_deactivated, 0) = 0
        and gm.current_revision = 1
        and gm.master_id = gi.wf_task_processrecordid
   -- Check data access
        and ( gm.master_orgentity_id is null
              or gom_user_is_admin() = 1
              or gm.master_orgentity_id in (
            select
                orgentity_id
            from
                view_user_organization_access_list
            where
                user_login_id = v('APP_USER')
        ) )
        and gom_user_task_instance_access(gi.wf_task_instance_id,
                                          v('APP_USER')) in ( 2 )
        and gt.wf_task_id = gi.wf_task_instance_taskid
        and wf.wf_id = gi.wf_id
        and gi.wf_task_instance_completed != 1
    order by
        gi.wf_task_instance_dueby asc;

