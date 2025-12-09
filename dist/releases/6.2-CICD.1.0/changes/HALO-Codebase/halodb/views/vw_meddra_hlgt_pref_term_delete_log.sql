-- liquibase formatted sql
-- changeset HALODB:1764329923200 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_hlgt_pref_term_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_hlgt_pref_term_delete_log.sql:null:afa799b6d21161afeb72efed36f8cdc67cc76256:create

create or replace force editionable view halodb.vw_meddra_hlgt_pref_term_delete_log (
    pk,
    meddra_hlgt_pref_term_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_hlgt_pref_term_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_hlgt_pref_term_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

