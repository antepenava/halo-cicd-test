-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329961499 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_event_listedness_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_event_listedness_delete_log.sql:null:5f41d52f23ddb94ee58f676f1f50e961d27b6d96:create

create or replace force editionable view interface_datamart.vw_gom_event_listedness_delete_log (
    pk,
    gom_event_listedness_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_event_listedness_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_event_listedness_delete_log src;

