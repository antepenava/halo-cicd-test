-- liquibase formatted sql
-- changeset HALODB:1764329892327 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2bfda_b_4_k_20_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2bfda_b_4_k_20_delete_log.sql:null:13d8b4c33a3f9e20c883823beaa3a4973a8f9c74:create

create or replace force editionable view halodb.vw_gom_e2bfda_b_4_k_20_delete_log (
    pk,
    gom_e2bfda_b_4_k_20_id,
    master_id,
    revision,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2bfda_b_4_k_20_id,
        src.master_id,
        src.revision,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_e2bfda_b_4_k_20_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

