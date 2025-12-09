-- liquibase formatted sql
-- changeset HALODB:1764329909942 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_wf_task_notifications_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_wf_task_notifications_load.sql:null:d217c1c6d976d940569052237d024c863b2133d9:create

create or replace force editionable view halodb.vw_gom_wf_task_notifications_load (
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
    last_modified_date,
    entity_id,
    notify_master_org_only,
    ignore_task_role_access,
    block_distribution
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
        last_modified_date,
        entity_id,
        notify_master_org_only,
        ignore_task_role_access,
        block_distribution
    from
        halodb.gom_wf_task_notifications_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

