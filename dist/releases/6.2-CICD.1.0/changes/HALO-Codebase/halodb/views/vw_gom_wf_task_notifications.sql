-- liquibase formatted sql
-- changeset HALODB:1764329909800 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_wf_task_notifications.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_wf_task_notifications.sql:null:e93f23f9c4f5c3b1542e07739f9634084e8aed50:create

create or replace force editionable view halodb.vw_gom_wf_task_notifications (
    id,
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
    last_modified_date,
    notify_master_org_only,
    ignore_task_role_access,
    entity_id
) as
    select
        id,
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
        last_modified_date,
        notify_master_org_only,
        ignore_task_role_access,
        src.entity_id
    from
        halodb.gom_wf_task_notifications src
    where
        entity_id = (
            select
                max(entity_id)
            from
                halodb.gom_wf
            where
                    wf_id = src.wf_id
                and entity_id in ( 1, sys_context('halo_ctx', 'HALO_ENTITY_ID') )
                and nullified_date is null
        );

