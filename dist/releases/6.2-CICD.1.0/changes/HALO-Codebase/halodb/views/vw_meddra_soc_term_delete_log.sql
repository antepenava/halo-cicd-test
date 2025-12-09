-- liquibase formatted sql
-- changeset HALODB:1764329925783 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_soc_term_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_soc_term_delete_log.sql:null:3e764f13c836f77943fbc267cb4705fc482cab83:create

create or replace force editionable view halodb.vw_meddra_soc_term_delete_log (
    pk,
    meddra_soc_term_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_soc_term_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_soc_term_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

