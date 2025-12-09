-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329964014 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_notifications.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_notifications.sql:null:deb0db39d73d55d88aa2f7dba10c9adf7014d06a:create

create or replace force editionable view interface_datamart.vw_gom_notifications (
    gom_notifications_id,
    notif_id,
    group_id,
    master_id,
    master_revision,
    recipient,
    sent_timestamp,
    last_modified_date,
    source_rowid
) as
    select
        src.gom_notifications_id,
        src.notif_id,
        src.group_id,
        src.master_id,
        src.master_revision,
        src.recipient,
        src.sent_timestamp,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_notifications src;

