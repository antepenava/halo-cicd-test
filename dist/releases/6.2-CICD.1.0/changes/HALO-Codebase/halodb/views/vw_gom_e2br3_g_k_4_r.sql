-- liquibase formatted sql
-- changeset HALODB:1764329896836 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_g_k_4_r.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_g_k_4_r.sql:null:9dec6291a2a13e8e85d977c6d0e25f8cb8d9b707:create

create or replace force editionable view halodb.vw_gom_e2br3_g_k_4_r (
    id,
    product_id,
    master_id,
    revision,
    seq_num,
    g_k_4_r_1a,
    g_k_4_r_1b,
    g_k_4_r_2,
    g_k_4_r_2_temp,
    g_k_4_r_3,
    g_k_4_r_4,
    g_k_4_r_5,
    g_k_4_r_6a,
    g_k_4_r_6b,
    g_k_4_r_7,
    g_k_4_r_7_local,
    g_k_4_r_8,
    g_k_4_r_8_local,
    g_k_4_r_9_1,
    g_k_4_r_9_1_codelist,
    g_k_4_r_9_1_local,
    frequency_b_4_k_5_3,
    g_k_4_r_9_2a,
    g_k_4_r_9_2b,
    g_k_4_r_10_1,
    g_k_4_r_10_1_local,
    g_k_4_r_10_1_codelist,
    g_k_4_r_10_2a,
    g_k_4_r_10_2b,
    g_k_4_r_11_1,
    g_k_4_r_11_1_local,
    g_k_4_r_11_1_codelist,
    g_k_4_r_11_2a,
    g_k_4_r_11_2b,
    g_k_4_r_cn_1,
    daily_dosage,
    expiration_date,
    last_modified_date,
    auto_calc_yes_no,
    mpd_st_pharm_form_id,
    who_pharm_form_id,
    entity_id
) as
    select
        src.id,
        src.product_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.g_k_4_r_1a,
        src.g_k_4_r_1b,
        src.g_k_4_r_2,
        src.g_k_4_r_2_temp,
        src.g_k_4_r_3,
        src.g_k_4_r_4,
        src.g_k_4_r_5,
        src.g_k_4_r_6a,
        src.g_k_4_r_6b,
        src.g_k_4_r_7,
        src.g_k_4_r_7_local,   -- B5
        src.g_k_4_r_8,
        src.g_k_4_r_8_local,   -- B5
        src.g_k_4_r_9_1,
        src.g_k_4_r_9_1_codelist,
        src.g_k_4_r_9_1_local,   -- B2
        src.frequency_b_4_k_5_3,
        src.g_k_4_r_9_2a,
        src.g_k_4_r_9_2b,
        src.g_k_4_r_10_1,
        src.g_k_4_r_10_1_local,   -- B5
        src.g_k_4_r_10_1_codelist,
        src.g_k_4_r_10_2a,
        src.g_k_4_r_10_2b,
        src.g_k_4_r_11_1,
        src.g_k_4_r_11_1_local,   -- B5
        src.g_k_4_r_11_1_codelist,
        src.g_k_4_r_11_2a,
        src.g_k_4_r_11_2b,
        src.g_k_4_r_cn_1,
        src.daily_dosage,   -- B9
        src.expiration_date,   -- B3
        src.last_modified_date,
        src.auto_calc_yes_no,
        src.mpd_st_pharm_form_id,
        src.who_pharm_form_id,
        src.entity_id
    from
        halodb.gom_e2br3_g_k_4_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

