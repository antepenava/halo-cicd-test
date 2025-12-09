-- liquibase formatted sql
-- changeset HALODB:1764329897170 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_g_k_9_i.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_g_k_9_i.sql:null:5c91610f16e32b44b6f9ebc71e140d4899fe5b06:create

create or replace force editionable view halodb.vw_gom_e2br3_g_k_9_i (
    id,
    product_id,
    event_id,
    master_id,
    revision,
    seq_num,
    g_k_9_i_cn_1,
    g_k_9_i_cn_2,
    g_k_9_i_1,
    g_k_9_i_2_r_listedness,
    g_k_9_i_2_r_1,
    g_k_9_i_2_r_2,
    g_k_9_i_2_r_2_kr_1,
    g_k_9_i_2_r_cn_1,
    g_k_9_i_2_r_cn_2,
    g_k_9_i_2_r_2_local,
    g_k_9_i_2_r_3,
    g_k_9_i_2_r_3_kr_1,
    g_k_9_i_2_r_3_kr_2,
    g_k_9_i_3_1a,
    g_k_9_i_3_1b,
    g_k_9_i_3_2a,
    g_k_9_i_3_2b,
    g_k_9_i_4,
    ae_dechallenge,
    ae_rechallenge,
    aer_dechallenge,
    aer_rechallenge,
    dev_event_desc,
    dev_event_desc_local,
    auto_calc_yes_no,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.product_id,
        src.event_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.g_k_9_i_cn_1,
        src.g_k_9_i_cn_2,
        src.g_k_9_i_1,
        src.g_k_9_i_2_r_listedness,
        src.g_k_9_i_2_r_1,
        src.g_k_9_i_2_r_2,
        src.g_k_9_i_2_r_2_kr_1,
        src.g_k_9_i_2_r_cn_1,
        src.g_k_9_i_2_r_cn_2,
        src.g_k_9_i_2_r_2_local,   -- B5
        src.g_k_9_i_2_r_3,
        src.g_k_9_i_2_r_3_kr_1,
        src.g_k_9_i_2_r_3_kr_2,
        src.g_k_9_i_3_1a,
        src.g_k_9_i_3_1b,
        src.g_k_9_i_3_2a,
        src.g_k_9_i_3_2b,
        src.g_k_9_i_4,
        src.ae_dechallenge,
        src.ae_rechallenge,
        src.aer_dechallenge,
        src.aer_rechallenge,
        src.dev_event_desc,   -- B8
        src.dev_event_desc_local,   -- B8
        src.auto_calc_yes_no,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_g_k_9_i src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

