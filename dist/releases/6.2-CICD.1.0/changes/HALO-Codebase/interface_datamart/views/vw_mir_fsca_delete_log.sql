-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329984599 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_fsca_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_fsca_delete_log.sql:null:fcb9e4382a3f766972f8c305ac6b5868bccc7d55:create

create or replace force editionable view interface_datamart.vw_mir_fsca_delete_log (
    pk,
    mir_fsca_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_fsca_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_fsca_delete_log src;

