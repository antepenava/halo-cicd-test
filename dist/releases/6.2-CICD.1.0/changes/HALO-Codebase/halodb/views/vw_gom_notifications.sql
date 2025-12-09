-- liquibase formatted sql
-- changeset HALODB:1764329902449 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_notifications.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_notifications.sql:null:eb73ca0f1680f9bee625b21fa20cd49dcdbceb64:create

create or replace force editionable view halodb.vw_gom_notifications (
    gom_notifications_id,
    notif_id,
    master_id,
    master_revision,
    recipient,
    sent_timestamp,
    group_id,
    last_modified_date,
    entity_id
) as
    select
        src.gom_notifications_id,
        src.notif_id,
        src.master_id,
        src.master_revision,
        src.recipient,
        src.sent_timestamp,
        src.group_id,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_notifications src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

