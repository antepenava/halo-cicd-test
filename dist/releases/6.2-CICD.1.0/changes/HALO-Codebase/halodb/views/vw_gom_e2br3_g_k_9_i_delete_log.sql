-- liquibase formatted sql
-- changeset HALODB:1764329897238 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_g_k_9_i_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_g_k_9_i_delete_log.sql:null:a2c77ee3d2eaa2e1ddb4b50b8013d65c669af71a:create

create or replace force editionable view halodb.vw_gom_e2br3_g_k_9_i_delete_log (
    pk,
    gom_e2br3_g_k_9_i_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_g_k_9_i_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_e2br3_g_k_9_i_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

