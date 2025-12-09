-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329997638 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_crt_jp_atc.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_crt_jp_atc.sql:null:49b862def53813302080f861a60753ee0adff1f6:create

create or replace force editionable view interface_datamart.vw_whodd_crt_jp_atc (
    whodd_crt_jp_atc_id,
    whodd_crt_jp_version_id,
    drug_code,
    atc_code,
    atc_text,
    official,
    official_description,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_crt_jp_atc_id,
        src.whodd_crt_jp_version_id,
        src.drug_code,
        src.atc_code,
        src.atc_text,
        src.official,
        src.official_description,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_crt_jp_atc src;

