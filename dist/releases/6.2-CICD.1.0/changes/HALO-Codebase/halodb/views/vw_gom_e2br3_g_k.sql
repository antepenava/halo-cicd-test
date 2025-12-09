-- liquibase formatted sql
-- changeset HALODB:1764329896412 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_g_k.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_g_k.sql:null:5d71bd4df73862e590021ce0f7c5176a20f14ade:create

create or replace force editionable view halodb.vw_gom_e2br3_g_k (
    id,
    master_id,
    revision,
    seq_num,
    sort_order,
    g_k_1,
    g_k_2_1_1a,
    g_k_2_1_1b,
    mpid_target_override,
    g_k_2_1_2a,
    g_k_2_1_2b,
    phpid_target_override,
    g_k_2_1_kr_1a,
    g_k_2_1_kr_1b,
    g_k_2_2,
    g_k_2_2_local,
    g_k_2_2_cn,
    drug_name_override,
    g_k_2_2_eu_1_invented_name,
    g_k_2_2_eu_2_scientific_name,
    g_k_2_2_eu_3_trademark_name,
    g_k_2_2_eu_4_strength_name,
    g_k_2_2_eu_5_form_name,
    g_k_2_4,
    g_k_2_5,
    g_k_3_1,
    g_k_3_2,
    g_k_3_3,
    g_k_3_3_local,
    g_k_5a,
    g_k_5b,
    g_k_6a,
    g_k_6b,
    g_k_8,
    g_k_11,
    g_k_11_local,
    g_k_cn_1,
    g_k_cn_2,
    g_k_cn_3,
    g_k_cn_4,
    product_type,
    unique_safety_db_product_id,
    uuid,
    drugsource,
    drugsourcetext,
    drugsourcetext_local,
    formulation_freetext,
    formulation_freetext_local,
    acute_flag,
    bioavailability_flag,
    black_triangle_flag,
    bt_assessor_flag,
    controlled_release_flag,
    blinded_derived_flag,
    migration_drug_term,
    migration_drug_type,
    migration_drug_code,
    scientific_code,
    mpd_st_pharm_form_id,
    map_reported_term_id,
    who_pharm_form_id,
    whodrug_id,
    whodrug_version,
    idf_jp_mpid,
    fda_g_k_10a,
    fda_g_k_1_a,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.sort_order,
        src.g_k_1,        -- Characterization
        src.g_k_2_1_1a,   -- MPID Version
        src.g_k_2_1_1b,   -- MPID Code
        src.mpid_target_override,
        src.g_k_2_1_2a,   -- PhPID Version
        src.g_k_2_1_2b,   -- PhPID Code
        src.phpid_target_override,
        src.g_k_2_1_kr_1a,   -- Medicinal Product Version (G.K.2.1.KR.1A)
        src.g_k_2_1_kr_1b,   -- Medicinal Product ID (G.K.2.1.KR.1B)
        src.g_k_2_2,
        src.g_k_2_2_local,   -- B5
        src.g_k_2_2_cn,   -- Chinese WHODrug product name
        src.drug_name_override,
        src.g_k_2_2_eu_1_invented_name,
        src.g_k_2_2_eu_2_scientific_name,
        src.g_k_2_2_eu_3_trademark_name,
        src.g_k_2_2_eu_4_strength_name,
        src.g_k_2_2_eu_5_form_name,
        src.g_k_2_4,   -- Country
        src.g_k_2_5,
        src.g_k_3_1,
        src.g_k_3_2,
        src.g_k_3_3,
        src.g_k_3_3_local,   -- B5
        src.g_k_5a,
        src.g_k_5b,
        src.g_k_6a,
        src.g_k_6b,
        src.g_k_8,
        src.g_k_11,
        src.g_k_11_local,   -- B5
        src.g_k_cn_1,   -- Generic Name of Drug (G.K.CN.1)
        src.g_k_cn_2,   -- Related Device (G.K.CN.2)
        src.g_k_cn_3,   -- Is the product owned by the holder? (G.K.CN.3)
        src.g_k_cn_4,   -- Approval/Acceptance Number (G.K.CN.4)
        src.product_type,
        src.unique_safety_db_product_id,
        src.uuid,
        src.drugsource,
        src.drugsourcetext,
        src.drugsourcetext_local,   -- B5
        src.formulation_freetext,
        src.formulation_freetext_local,   -- B8
        src.acute_flag,
        src.bioavailability_flag,
        src.black_triangle_flag,
        src.bt_assessor_flag,
        src.controlled_release_flag,
        src.blinded_derived_flag,
        src.migration_drug_term,
        src.migration_drug_type,
        src.migration_drug_code,
   --SRC.INPUT_KEY,
        src.scientific_code,
        src.mpd_st_pharm_form_id,
        src.map_reported_term_id,
        src.who_pharm_form_id,
        src.whodrug_id,
        src.whodrug_version,
        src.idf_jp_mpid,
        src.fda_g_k_10a,         --Column Added , HLP-2202
        src.fda_g_k_1_a,         --Column Added , HLP-2202
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_g_k src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

