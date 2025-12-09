-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329961352 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_event_adjudication_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_event_adjudication_delete_log.sql:null:bd11ba3e0acbabe28d04a00d70bd6afde3685b67:create

create or replace force editionable view interface_datamart.vw_gom_event_adjudication_delete_log (
    pk,
    gom_event_adjudication_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_event_adjudication_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_event_adjudication_delete_log src;

