-- liquibase formatted sql
-- changeset HALO:1764329057455 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_my_tasks_overview_assigned.sql
-- sqlcl_snapshot src/database/halo/views/view_my_tasks_overview_assigned.sql:null:f865b503bffb378a567b50575ed343f22c88aa6a:create

create or replace force editionable view halo.view_my_tasks_overview_assigned (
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
    master_duedate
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
        end                                                    css_style,
        gi.wf_task_instance_id                                 as wf_task_instance_id,
        gi.wf_id                                               as wf_id,
        gom_wf.wf_recordprefix                                 as prefix,
        gm.master_title                                        as title,
        gm.master_lastchanged,
        gm.master_user_id,
        gm.master_orgentity_id,
        gm.master_created_by                                   creator,
        (
            select
                territories
            from
                view_master_territories
            where
                    master_id = gm.master_id
                and revision = gm.revision
        )                                                      territories,
        gom_wf.wf_name,
        gm.master_priority                                     priority,
        gm.master_duedate
    from
        gom_wf_task_instance gi,
        gom_wf_tasks         gt,
        gom_wf,
        gom_process_master   gm
    where
            nvl(gm.master_deactivated, 0) = 0
        and gm.current_revision = 1
        and gm.master_id = gi.wf_task_processrecordid
        and gm.revision = gi.process_record_revision
            -- Check data access
        and gm.master_orgentity_id in (
            select
                orgentity_id
            from
                view_user_organization_access_list
            where
                user_login_id = v('APP_USER')
        )
        and gm.master_user_id = v('APP_USER')
        and gt.wf_task_id = gi.wf_task_instance_taskid
        and gom_wf.wf_id = gi.wf_id
        and gi.wf_task_instance_completed != 1
        and wf_task_instance_taskid in (
            select
                wf_task_id
            from
                     gom_wf_tasks gt
                join gom_users_in_groups gg -- Get information on users specific assigned roles 
                 on gg.users_in_groups_usergroup_id = gt.wf_task_assignment_1
                                               and gg.users_in_groups_user_id = v('APP_USER')
        )
        and gm.master_lastchanged > current_date - 1 /* Performance opt. - view causes massive performance issues as-is. This is a workaround until further notice (psp, 31-may-2023) */
    order by
        gi.wf_task_instance_dueby asc;

