-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329986398 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_reporter_details_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_reporter_details_delete_log.sql:null:ba953f0a1706f83ab262f1c524887cd1d4be02d2:create

create or replace force editionable view interface_datamart.vw_mir_reporter_details_delete_log (
    pk,
    mir_reporter_details_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_reporter_details_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_reporter_details_delete_log src;

