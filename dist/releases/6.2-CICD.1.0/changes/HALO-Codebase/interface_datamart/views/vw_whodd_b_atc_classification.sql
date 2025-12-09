-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329995478 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_b_atc_classification.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_b_atc_classification.sql:null:d0d72acaeb3929dadcf40af79746176b06552dce:create

create or replace force editionable view interface_datamart.vw_whodd_b_atc_classification (
    whodd_b_atc_classification_id,
    whodd_b_version_id,
    drug_record_number,
    seq_num1,
    seq_num2,
    check_digit,
    atc_code,
    year_quarter,
    official_atc_code,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_b_atc_classification_id,
        whodd_b_version_id,
        src.drug_record_number,
        src.seq_num1,
        src.seq_num2,
        src.check_digit,
        src.atc_code,
        src.year_quarter,
        src.official_atc_code,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_b_atc_classification src;

