-- liquibase formatted sql
-- changeset HALODB:1764329895934 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_e_mig_gtt.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_e_mig_gtt.sql:null:d47bdfd501c30b904478a509a4a151a29a951d85:create

create or replace force editionable view halodb.vw_gom_e2br3_e_mig_gtt (
    gom_e2br3_e_mig_gtt_id,
    event_id,
    master_id,
    revision,
    e_i_2_1b,
    g_k_9_i_3_1a,
    g_k_9_i_3_1b,
    g_k_9_i_3_2a,
    g_k_9_i_3_2b,
    entity_id
) as
    select
        src.gom_e2br3_e_mig_gtt_id,
        src.event_id,
        src.master_id,
        src.revision,
        src.e_i_2_1b,
        src.g_k_9_i_3_1a,
        src.g_k_9_i_3_1b,
        src.g_k_9_i_3_2a,
        src.g_k_9_i_3_2b,
        src.entity_id
    from
        halodb.gom_e2br3_e_mig_gtt src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

