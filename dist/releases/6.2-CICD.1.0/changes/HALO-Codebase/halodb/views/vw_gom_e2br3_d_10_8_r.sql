-- liquibase formatted sql
-- changeset HALODB:1764329894392 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_d_10_8_r.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_d_10_8_r.sql:null:d4915d7c70c82f433ca2b46d190da2275255a227:create

create or replace force editionable view halodb.vw_gom_e2br3_d_10_8_r (
    id,
    master_id,
    revision,
    seq_num,
    d_10_8_r_1,
    d_10_8_r_1_local,
    d_10_8_r_1_kr_1a,
    d_10_8_r_1_kr_1b,
    d_10_8_r_1_eu_1_invented_name,
    d_10_8_r_1_eu_2_scientific_name,
    d_10_8_r_1_eu_3_trademark_name,
    d_10_8_r_1_eu_4_strength_name,
    d_10_8_r_1_eu_5_form_name,
    d_10_8_r_1_eu_6_container_name,
    d_10_8_r_1_eu_8_intended_use,
    drug_name_override,
    d_10_8_r_2a,
    d_10_8_r_2b,
    mpid_target_override,
    d_10_8_r_3a,
    d_10_8_r_3b,
    phpid_target_override,
    d_10_8_r_4,
    d_10_8_r_5,
    d_10_8_r_6a,
    d_10_8_r_6b,
    d_10_8_r_6b_soc_code,
    d_10_8_r_6b_hlgt_code,
    d_10_8_r_6b_hlt_code,
    d_10_8_r_6b_pt_code,
    d_10_8_r_7a,
    d_10_8_r_7b,
    d_10_8_r_7b_soc_code,
    d_10_8_r_7b_hlgt_code,
    d_10_8_r_7b_hlt_code,
    d_10_8_r_7b_pt_code,
    atc_code,
    formulation_freetext,
    formulation_freetext_local,
    blinded_derived_flag,
    black_triangle_flag,
    migration_drug_term,
    migration_drug_type,
    migration_drug_code,
    mpd_st_pharm_form_id,
    scientific_code,
    map_reported_term_id,
    who_pharm_form_id,
    whodrug_id,
    whodrug_version,
    idf_jp_mpid,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.d_10_8_r_1,
        src.d_10_8_r_1_local,   -- B5
        src.d_10_8_r_1_kr_1a,   -- Existing Version
        src.d_10_8_r_1_kr_1b,   -- Existing Name
        src.d_10_8_r_1_eu_1_invented_name,
        src.d_10_8_r_1_eu_2_scientific_name,
        src.d_10_8_r_1_eu_3_trademark_name,
        src.d_10_8_r_1_eu_4_strength_name,
        src.d_10_8_r_1_eu_5_form_name,
        src.d_10_8_r_1_eu_6_container_name,   -- B3
        src.d_10_8_r_1_eu_8_intended_use,   -- B3
        src.drug_name_override,
   --SRC.DEVICE_NAME,
        src.d_10_8_r_2a,
        src.d_10_8_r_2b,
   --SRC.D_10_8_R_2B_KR_VERSION,   -- New WHODD DC HLP-9411 Duplicate dont add
   --SRC.D_10_8_R_2B_KR_MPID,   -- New WHODD DC HLP-9411 Duplicate dont add
        src.mpid_target_override,
        src.d_10_8_r_3a,
        src.d_10_8_r_3b,
        src.phpid_target_override,
        src.d_10_8_r_4,
        src.d_10_8_r_5,
        src.d_10_8_r_6a,
        src.d_10_8_r_6b,
        src.d_10_8_r_6b_soc_code,
        src.d_10_8_r_6b_hlgt_code,
        src.d_10_8_r_6b_hlt_code,
        src.d_10_8_r_6b_pt_code,
        src.d_10_8_r_7a,
        src.d_10_8_r_7b,
        src.d_10_8_r_7b_soc_code,
        src.d_10_8_r_7b_hlgt_code,
        src.d_10_8_r_7b_hlt_code,
        src.d_10_8_r_7b_pt_code,
        src.atc_code,
        src.formulation_freetext,
        src.formulation_freetext_local,   -- B1
        src.blinded_derived_flag,
        src.black_triangle_flag,
        src.migration_drug_term,
        src.migration_drug_type,
        src.migration_drug_code,
   --SRC.INPUT_KEY,
        src.mpd_st_pharm_form_id,
        src.scientific_code,   -- B1
        src.map_reported_term_id,
        src.who_pharm_form_id,
        src.whodrug_id,
        src.whodrug_version,
        src.idf_jp_mpid,   -- New
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_d_10_8_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

