-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329949680 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_drug_dosage.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_drug_dosage.sql:null:38d9d5c9430bbdf27d54b5eb2f88c50deeb48ada:create

create or replace force editionable view interface_datamart.vw_adr_drug_dosage (
    adr_drug_dosage_id,
    adr_drug_id,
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
    source_rowid
) as
    select
        src.id         as adr_drug_dosage_id,
        src.product_id as adr_drug_id,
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
        src.rowid      as source_rowid
    from
        halodb.vw_gom_e2br3_g_k_4_r src;

