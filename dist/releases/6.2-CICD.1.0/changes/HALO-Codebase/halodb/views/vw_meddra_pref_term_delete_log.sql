-- liquibase formatted sql
-- changeset HALODB:1764329923839 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_pref_term_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_pref_term_delete_log.sql:null:557f6d3097bf901075475ba1c7c291c05152da78:create

create or replace force editionable view halodb.vw_meddra_pref_term_delete_log (
    pk,
    meddra_pref_term_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_pref_term_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_pref_term_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

