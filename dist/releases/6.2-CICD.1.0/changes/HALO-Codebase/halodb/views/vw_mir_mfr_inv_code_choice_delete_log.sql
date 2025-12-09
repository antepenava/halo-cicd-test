-- liquibase formatted sql
-- changeset HALODB:1764329929451 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_mfr_inv_code_choice_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_mfr_inv_code_choice_delete_log.sql:null:f9296795ed9a1de29b9ada65e080df984bfb4f39:create

create or replace force editionable view halodb.vw_mir_mfr_inv_code_choice_delete_log (
    pk,
    mir_mfr_inv_code_choice_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_mfr_inv_code_choice_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_mfr_inv_code_choice_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

