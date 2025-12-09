-- liquibase formatted sql
-- changeset HALODB:1764329923563 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_intl_ord_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_intl_ord_delete_log.sql:null:4f3bde7a316b780628e3d3f1daf6b08c509a2b4b:create

create or replace force editionable view halodb.vw_meddra_intl_ord_delete_log (
    pk,
    meddra_intl_ord_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_intl_ord_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_intl_ord_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

