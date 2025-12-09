-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329970015 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_wf_task_notifications.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_wf_task_notifications.sql:null:a05d2e4fbca627afc7fb7fc45f8d0c7bcdd0af17:create

create or replace force editionable view interface_datamart.vw_gom_wf_task_notifications (
    gom_wf_task_notifications_id,
    wf_id,
    wf_task_id,
    usergroup_id,
    notify_creator,
    notify_assignee,
    where_clause,
    in_app_notification,
    notify_assign_group,
    type,
    notification_message,
    mail_subject,
    rerouted,
    routeback,
    block_distribution,
    notify_master_org_only,
    ignore_task_role_access,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as gom_wf_task_notifications_id,
        src.wf_id,
        src.wf_task_id,
        src.usergroup_id,
        src.notify_creator,
        src.notify_assignee,
        src.where_clause,
        src.in_app_notification,
        src.notify_assign_group,
        src.type,
        src.notification_message,
        src.mail_subject,
        src.rerouted,
        src.routeback,
        src.block_distribution,
        src.notify_master_org_only,
        src.ignore_task_role_access,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_wf_task_notifications src;

