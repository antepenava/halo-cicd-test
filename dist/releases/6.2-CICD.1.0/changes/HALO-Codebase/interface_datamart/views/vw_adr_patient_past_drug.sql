-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329952476 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_patient_past_drug.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_patient_past_drug.sql:null:9c0ee3cd53279e96c0c0d3d2aa74fc25bb1edb61:create

create or replace force editionable view interface_datamart.vw_adr_patient_past_drug (
    adr_patient_past_drug_id,
    master_id,
    revision,
    seq_num,
    d_8_r_1,
    d_8_r_1_local,
    d_8_r_1_kr_1a,
    d_8_r_1_kr_1b,
    d_8_r_1_eu_1_invented_name,
    d_8_r_1_eu_2_scientific_name,
    d_8_r_1_eu_3_trademark_name,
    d_8_r_1_eu_4_strength_name,
    d_8_r_1_eu_5_form_name,
    d_8_r_1_eu_6_container_name,
    d_8_r_1_eu_8_intended_use,
    device_name,
    drug_name_override,
    d_8_r_2a,
    d_8_r_2b,
    mpid_target_override,
    d_8_r_3a,
    d_8_r_3b,
    phpid_target_override,
    d_8_r_4,
    d_8_r_5,
    d_8_r_6a,
    d_8_r_6b,
    d_8_r_6b_decode,
    d_8_r_6b_soc_code,
    d_8_r_6b_hlgt_code,
    d_8_r_6b_hlt_code,
    d_8_r_6b_pt_code,
    d_8_r_7a,
    d_8_r_7b,
    d_8_r_7b_decode,
    d_8_r_7b_soc_code,
    d_8_r_7b_hlgt_code,
    d_8_r_7b_hlt_code,
    d_8_r_7b_pt_code,
    condition_type_id,
    atc_code,
    atc_code_decode,
    formulation_freetext,
    formulation_freetext_local,
    blinded_derived_flag,
    black_triangle_flag,
    migration_drug_term,
    migration_drug_type,
    migration_drug_code,
    scientific_code,
    map_reported_term_id,
    coded_mpd_pi_id,
    whodrug_id,
    whodrug_version,
    idf_jp_mpid,
    coded_modified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.id          as adr_patient_past_drug_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.d_8_r_1,
        src.d_8_r_1_local,   -- B5
        src.d_8_r_1_kr_1a,   -- Existing Version
        src.d_8_r_1_kr_1b,   -- Existing Name
        src.d_8_r_1_eu_1_invented_name,
        src.d_8_r_1_eu_2_scientific_name,
        src.d_8_r_1_eu_3_trademark_name,
        src.d_8_r_1_eu_4_strength_name,
        src.d_8_r_1_eu_5_form_name,
        src.d_8_r_1_eu_6_container_name,   -- B3 HLP-9361
        src.d_8_r_1_eu_8_intended_use,   -- B3 HLP-9361
        src.device_name,   -- B1
        src.drug_name_override,
        src.d_8_r_2a,
        src.d_8_r_2b,
   --SRC.D_8_R_2B_KR_VERSION,   -- New WHODD DC HLP-9411 Duplicate dont add
   --SRC.D_8_R_2B_KR_MPID,   -- New WHODD DC HLP-9411 Duplicate dont add
        src.mpid_target_override,
        src.d_8_r_3a,
        src.d_8_r_3b,
        src.phpid_target_override,
        src.d_8_r_4,
        src.d_8_r_5,
        src.d_8_r_6a,
        src.d_8_r_6b,
        (
            select
                vw.llt_name
            from
                halodb.vw_meddra_low_level_term vw
            where
                    vw.llt_code = src.d_8_r_6b
                and vw.meddra_version = halo.gom_get_common_profile_value('MedDRA', 'MEDDRA_CURRENT_VERSION')   -- Exception: use Function in HALO
                and vw.language_code = 'EN'
        )               as d_8_r_6b_decode,
        src.d_8_r_6b_soc_code,
        src.d_8_r_6b_hlgt_code,
        src.d_8_r_6b_hlt_code,
        src.d_8_r_6b_pt_code,
        src.d_8_r_7a,
        src.d_8_r_7b,
        (
            select
                vw.llt_name
            from
                halodb.vw_meddra_low_level_term vw
            where
                    vw.llt_code = src.d_8_r_7b
                and vw.meddra_version = halo.gom_get_common_profile_value('MedDRA', 'MEDDRA_CURRENT_VERSION')   -- Exception: use Function in HALO
                and vw.language_code = 'EN'
        )               as d_8_r_7b_decode,
        src.d_8_r_7b_soc_code,
        src.d_8_r_7b_hlgt_code,
        src.d_8_r_7b_hlt_code,
        src.d_8_r_7b_pt_code,
        src.condition_type_id,   -- B1
        src.atc_code,
        (
            select
                lk.atc_code_desc
            from
                halodb.vw_mpd_st_atc lk
            where
                    lk.atc_code = src.atc_code
                and lk.replaced_date is null
                and lk.nullified_date is null
        )               as atc_code_decode,
        src.formulation_freetext,
        src.formulation_freetext_local,   -- B1 HLP-9361
        src.blinded_derived_flag,
        src.black_triangle_flag,
        src.migration_drug_term,
        src.migration_drug_type,
        src.migration_drug_code,
   --SRC.INPUT_KEY,
        src.scientific_code,      -- B1
        src.map_reported_term_id,
        m.mpd_pi_id     as coded_mpd_pi_id,
        src.whodrug_id,
        src.whodrug_version,
        src.idf_jp_mpid,   -- New WHODD DC HLP-9411
        m.modified_date as coded_modified_date,
        coalesce(
            greatest(m.modified_date, src.last_modified_date),
            m.modified_date,
            src.last_modified_date
        )               as last_modified_date,
        src.rowid       as source_rowid
    from
        halodb.vw_gom_e2br3_d_8_r   src
        left join halodb.vw_map_reported_term m on src.map_reported_term_id = m.map_reported_term_id;

