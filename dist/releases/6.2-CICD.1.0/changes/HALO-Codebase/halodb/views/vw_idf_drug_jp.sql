-- liquibase formatted sql
-- changeset HALODB:1764329915933 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_idf_drug_jp.sql
-- sqlcl_snapshot src/database/halodb/views/vw_idf_drug_jp.sql:null:37b7e27f58056a198b3fb9dc8f0d48497b3d348c:create

create or replace force editionable view halodb.vw_idf_drug_jp (
    idf_drug_jp_id,
    release_version,
    release_file_type,
    maintenance_seq,
    maintenance_time,
    maintenance_flag,
    drug_code,
    drug_classification,
    usage_classification_1,
    usage_classification_2,
    standard_name_code,
    drug_name_kanji,
    drug_name_kana,
    generic_name_kanji,
    generic_name_kana,
    manufacturer_code,
    manufacturer_abbrev,
    dosage_form_code,
    dosage_form_code_01,
    dosage_form_code_02,
    dosage_form_code_03,
    dosage_form_code_04,
    dosage_form_code_05,
    dosage_form_code_06,
    dosage_form_code_07,
    dosage_form_code_08,
    dosage_form_code_09,
    dosage_form_code_10,
    drug_code_category_1,
    drug_code_category_2,
    loaded_timestamp,
    processed_timestamp,
    last_modified_date
) as
    select
        src.idf_drug_jp_id,
        src.release_version,
        src.release_file_type,
        src.maintenance_seq,
        src.maintenance_time,
        src.maintenance_flag,
        src.drug_code,
        src.drug_classification,
        src.usage_classification_1,
        src.usage_classification_2,
        src.standard_name_code,
        src.drug_name_kanji,
        src.drug_name_kana,
        src.generic_name_kanji,
        src.generic_name_kana,
        src.manufacturer_code,
        src.manufacturer_abbrev,
        src.dosage_form_code,
        src.dosage_form_code_01,
        src.dosage_form_code_02,
        src.dosage_form_code_03,
        src.dosage_form_code_04,
        src.dosage_form_code_05,
        src.dosage_form_code_06,
        src.dosage_form_code_07,
        src.dosage_form_code_08,
        src.dosage_form_code_09,
        src.dosage_form_code_10,
        src.drug_code_category_1,
        src.drug_code_category_2,
        src.loaded_timestamp,
        src.processed_timestamp,
        src.last_modified_date
    from
        halodb.idf_drug_jp src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

