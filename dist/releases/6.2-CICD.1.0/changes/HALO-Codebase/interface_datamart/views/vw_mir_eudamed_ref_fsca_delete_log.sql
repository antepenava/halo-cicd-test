-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329984362 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_eudamed_ref_fsca_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_eudamed_ref_fsca_delete_log.sql:null:4b8fb0cc7ee8315a04bcbeb5cbb2f0b916302f99:create

create or replace force editionable view interface_datamart.vw_mir_eudamed_ref_fsca_delete_log (
    pk,
    mir_eudamed_ref_fsca_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_eudamed_ref_fsca_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_eudamed_ref_fsca_delete_log src;

