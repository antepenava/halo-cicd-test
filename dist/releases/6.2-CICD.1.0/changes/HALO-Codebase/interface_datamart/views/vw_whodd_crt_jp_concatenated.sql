-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329997716 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_crt_jp_concatenated.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_crt_jp_concatenated.sql:null:ebf0f3ca478be987e8d3dcbdde89b2dbdd54353f:create

create or replace force editionable view interface_datamart.vw_whodd_crt_jp_concatenated (
    whodd_crt_jp_version_id,
    whodd_crt_jp_id_mapping_id,
    whodd_crt_jp_generic_names_id,
    whodd_crt_jp_atc_id,
    drug_code,
    idf_code,
    dictionary_type,
    generic_name,
    atc_code,
    atc_text,
    official,
    official_description,
    language_code,
    last_modified_date
) as
    select
        src.whodd_crt_jp_version_id,
        src.whodd_crt_jp_id_mapping_id,
        src.whodd_crt_jp_generic_names_id,
        src.whodd_crt_jp_atc_id,
        src.drug_code,
        src.idf_code,
        src.dictionary_type,
        src.generic_name,
        src.atc_code,
        src.atc_text,
        src.official,
        src.official_description,
        src.language_code,
        src.last_modified_date
    from
        halodb.vw_whodd_crt_jp_concatenated src;

