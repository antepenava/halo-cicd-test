-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329987013 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_trend_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_trend_delete_log.sql:null:85d7abd1581581b01afa68fa169dad50207f6519:create

create or replace force editionable view interface_datamart.vw_mir_trend_delete_log (
    pk,
    mir_trend_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_trend_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_trend_delete_log src;

