-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329986093 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_psr_id_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_psr_id_delete_log.sql:null:95679ab1b1757aacffab2675b7406a65c8260dd9:create

create or replace force editionable view interface_datamart.vw_mir_psr_id_delete_log (
    pk,
    mir_psr_id_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_psr_id_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_psr_id_delete_log src;

