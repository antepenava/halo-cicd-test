-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329985471 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_nca_ref_fsca_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_nca_ref_fsca_delete_log.sql:null:c0e081417eba79f93abd524bfec172065854e7e2:create

create or replace force editionable view interface_datamart.vw_mir_nca_ref_fsca_delete_log (
    pk,
    mir_nca_ref_fsca_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_nca_ref_fsca_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_nca_ref_fsca_delete_log src;

