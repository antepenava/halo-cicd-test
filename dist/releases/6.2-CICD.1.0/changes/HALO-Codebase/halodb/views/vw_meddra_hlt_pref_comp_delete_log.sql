-- liquibase formatted sql
-- changeset HALODB:1764329923327 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_hlt_pref_comp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_hlt_pref_comp_delete_log.sql:null:68f6a514b95ee52c0a1a4fbbf15ebda91eaee4c4:create

create or replace force editionable view halodb.vw_meddra_hlt_pref_comp_delete_log (
    pk,
    meddra_hlt_pref_comp_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_hlt_pref_comp_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_hlt_pref_comp_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

