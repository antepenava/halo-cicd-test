-- liquibase formatted sql
-- changeset HALODB:1764329896992 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_g_k_7_r.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_g_k_7_r.sql:null:ec694ca9bfc271650bcbc92bdb299b5559017b4c:create

create or replace force editionable view halodb.vw_gom_e2br3_g_k_7_r (
    id,
    master_id,
    revision,
    product_id,
    seq_num,
    g_k_7_r_1,
    g_k_7_r_1_local,
    g_k_7_r_2a,
    g_k_7_r_2b,
    g_k_7_r_2b_soc_code,
    g_k_7_r_2b_hlgt_code,
    g_k_7_r_2b_hlt_code,
    g_k_7_r_2b_pt_code,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.product_id,
        src.seq_num,
        src.g_k_7_r_1,
        src.g_k_7_r_1_local,   -- B5
        src.g_k_7_r_2a,
        src.g_k_7_r_2b,
        src.g_k_7_r_2b_soc_code,
        src.g_k_7_r_2b_hlgt_code,
        src.g_k_7_r_2b_hlt_code,
        src.g_k_7_r_2b_pt_code,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_g_k_7_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

