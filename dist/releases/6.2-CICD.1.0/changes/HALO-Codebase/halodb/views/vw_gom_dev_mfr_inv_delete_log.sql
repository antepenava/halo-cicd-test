-- liquibase formatted sql
-- changeset HALODB:1764329891297 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_dev_mfr_inv_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_dev_mfr_inv_delete_log.sql:null:ab197b55cb01714a711e8ff51e7b10bbfc293c8d:create

create or replace force editionable view halodb.vw_gom_dev_mfr_inv_delete_log (
    pk,
    gom_dev_mfr_inv_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_dev_mfr_inv_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_dev_mfr_inv_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

