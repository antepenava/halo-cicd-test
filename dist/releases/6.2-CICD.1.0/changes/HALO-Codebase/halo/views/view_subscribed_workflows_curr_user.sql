-- liquibase formatted sql
-- changeset HALO:1764329075077 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_subscribed_workflows_curr_user.sql
-- sqlcl_snapshot src/database/halo/views/view_subscribed_workflows_curr_user.sql:null:51a1a021c1fd60753010f1b449fc9a48c6e7ac4a:create

create or replace force editionable view halo.view_subscribed_workflows_curr_user (
    wf_name,
    wf_id,
    wf_coreprocess,
    process,
    wf_task_name,
    wf_task_id,
    wf_task_sortorder
) as
    select distinct
        gw.wf_name,
        gw.wf_id,
        gw.wf_coreprocess,
        vp.process,
        gwt.wf_task_name,
        gwt.wf_task_id,
        gwt.wf_task_sortorder
    from
             gom_wf gw
        join gom_wf_tasks        gwt
        left join gom_usergroups      gu
        left join gom_users_in_groups gug on gug.users_in_groups_usergroup_id = usergroup_id
                                             and ( gug.users_in_groups_user_id = v('APP_USER') ) on gu.usergroup_id = gwt.wf_task_assignment_1
                                             on gwt.wf_id = gw.wf_id
        join view_processes      vp on vp.process_id = gw.wf_coreprocess
    where
        gug.users_in_groups_usergroup_id is not null
        or gom_user_is_admin() = 1
        and gw.wf_enabled = 1
        and gwt.wf_task_disabled = 0;

