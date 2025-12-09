-- liquibase formatted sql
-- changeset HALO:1764329076174 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_wf_task_notifications.sql
-- sqlcl_snapshot src/database/halo/views/view_wf_task_notifications.sql:null:870f4aa693c7f99dde2d11ccee9796fbb3fcbd5e:create

create or replace force editionable view halo.view_wf_task_notifications (
    wf_task_id,
    user_group,
    creator,
    assignee,
    where_clause,
    in_app,
    type,
    notification_message,
    mail_subject,
    rerouted,
    routeback
) as
    select
        n.wf_task_id,
        (
            select
                gu.usergroup_name
            from
                gom_usergroups gu
            where
                gu.usergroup_id = n.usergroup_id
        )                                           user_group,
        decode(n.notify_creator, 1, 'CREATOR', '')  creator,
        decode(n.notify_assignee, 1, 'ASSIGNEE')    assignee,
        n.where_clause,
        decode(n.in_app_notification, 'IN_APP', '') in_app,
        decode(n.type, 1, 'On creation', 2, 'On completion',
               3, 'Custom / backend', '')           type,
        n.notification_message,
        n.mail_subject,
        decode(n.rerouted, 1, 'Only when re-routed', 0, 'Not when re-routed',
               '')                                  rerouted,
        decode(n.routeback, 1, 'Only when routing back', 0, 'Not when routing back',
               '')                                  routeback
    from
        gom_wf_task_notifications n;

