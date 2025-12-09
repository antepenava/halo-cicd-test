-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329949026 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_drug.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_drug.sql:null:5d2739c6934dbae3036677b7978ecee088a0eef4:create

create or replace force editionable view interface_datamart.vw_adr_drug (
    adr_drug_id,
    master_id,
    revision,
    seq_num,
    sort_order,
    g_k_1,
    g_k_1_decode,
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
    g_k_2_4_decode,
    g_k_2_5,
    g_k_2_5_decode,
    g_k_3_1,
    g_k_3_2,
    g_k_3_2_decode,
    g_k_3_3,
    g_k_3_3_local,
    g_k_5a,
    g_k_5b,
    g_k_6a,
    g_k_6b,
    g_k_8,
    g_k_8_decode,
    g_k_11,
    g_k_11_local,
    g_k_cn_1,
    g_k_cn_2,
    g_k_cn_3,
    g_k_cn_4,
    product_type,
    product_type_decode,
    unique_safety_db_product_id,
    uuid,
    drugsource,
    drugsource_decode,
    drugsourcetext,
    drugsourcetext_local,
    formulation_freetext,
    formulation_freetext_local,
    acute_flag,
    acute_flag_decode,
    bioavailability_flag,
    bioavailability_flag_decode,
    black_triangle_flag,
    black_triangle_flag_decode,
    bt_assessor_flag,
    bt_assessor_flag_decode,
    controlled_release_flag,
    controlled_release_flag_decode,
    blinded_derived_flag,
    migration_drug_term,
    migration_drug_type,
    migration_drug_code,
    scientific_code,
    map_reported_term_id,
    coded_mpd_pi_id,
    coded_modified_date,
    whodrug_id,
    whodrug_version,
    idf_jp_mpid,
    last_modified_date,
    source_rowid
) as
    select
        src.id                                    as adr_drug_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.sort_order,
        src.g_k_1,        -- Characterization
        (
            select
                lk.description
            from
                halodb.vw_lk_adr_drug_characterisation lk
            where
                lk.code = src.g_k_1
        )                                         as g_k_1_decode,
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
        (
            select
                lk.territory
                || ' ('
                || lk.iso2char
                || ')'
            from
                halo.view_territories lk   -- Exception: use View in HALO
            where
                lk.iso2char = src.g_k_2_4
        )                                         as g_k_2_4_decode,
        src.g_k_2_5,
        (
            select
                lk.lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 502
                and lk.lv_charval1 = src.g_k_2_5
        )                                         as g_k_2_5_decode,
        src.g_k_3_1,
        src.g_k_3_2,
        (
            select
                lk.territory
                || ' ('
                || lk.iso2char
                || ')'
            from
                halo.view_territories lk   -- Exception: use View in HALO
            where
                lk.iso2char = src.g_k_3_2
        )                                         as g_k_3_2_decode,
        src.g_k_3_3,
        src.g_k_3_3_local,   -- B5
        src.g_k_5a,
        src.g_k_5b,
        src.g_k_6a,
        src.g_k_6b,
        src.g_k_8,
        (
            select
                lk.lv_charval1
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 515
                and lk.lv_numval1 = src.g_k_8
        )                                         as g_k_8_decode,
        src.g_k_11,
        src.g_k_11_local,   -- B5
        src.g_k_cn_1,   -- Generic Name of Drug (G.K.CN.1)
        src.g_k_cn_2,   -- Related Device (G.K.CN.2)
        src.g_k_cn_3,   -- Is the product owned by the holder? (G.K.CN.3)
        src.g_k_cn_4,   -- Approval/Acceptance Number (G.K.CN.4)
        src.product_type,
        (
            select
                lk.lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 610
                and lk.lv_numval1 = src.product_type
        )                                         as product_type_decode,
        src.unique_safety_db_product_id,
        src.uuid,
        src.drugsource,
        (
            select
                lk.lv_charval1
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 110
                and lk.lv_numval1 = src.drugsource
        )                                         as drugsource_decode,
        src.drugsourcetext,
        src.drugsourcetext_local,   -- B5
        src.formulation_freetext,
        src.formulation_freetext_local,   -- B8
        src.acute_flag,
        decode(src.acute_flag, 0, 'No', 1, 'Yes',
               2, 'NA', 3, 'Unknown', null)       as acute_flag_decode,
        src.bioavailability_flag,
        decode(src.bioavailability_flag, 0, 'No', 1, 'Yes',
               2, 'NA', 3, 'Unknown', null)       as bioavailability_flag_decode,
        src.black_triangle_flag,
        decode(src.black_triangle_flag, 0, 'No', 1, 'Yes',
               2, 'NA', 3, 'Unknown', null)       as black_triangle_flag_decode,
        src.bt_assessor_flag,
        decode(src.bt_assessor_flag, 0, 'No', 1, 'Yes',
               2, 'NA', 3, 'Unknown', null)       as bt_assessor_flag_decode,
        src.controlled_release_flag,
        decode(src.controlled_release_flag, 0, 'No', 1, 'Yes',
               2, 'NA', 3, 'Unknown', null)       as controlled_release_flag_decode,
        src.blinded_derived_flag,
        src.migration_drug_term,
        src.migration_drug_type,
        src.migration_drug_code,
   --SRC.INPUT_KEY,
        src.scientific_code,
        src.map_reported_term_id,
        m.mpd_pi_id                               as coded_mpd_pi_id,
        coalesce(m.modified_date, m.created_date) as coded_modified_date,
        src.whodrug_id,
        src.whodrug_version,
        src.idf_jp_mpid,
        coalesce(
            greatest(
                coalesce(m.modified_date, m.created_date),
                src.last_modified_date
            ),
            coalesce(m.modified_date, m.created_date),
            src.last_modified_date
        )                                         as last_modified_date,
        src.rowid                                 as source_rowid
    from
        halodb.vw_gom_e2br3_g_k     src
        left join halodb.vw_map_reported_term m on src.map_reported_term_id = m.map_reported_term_id;

