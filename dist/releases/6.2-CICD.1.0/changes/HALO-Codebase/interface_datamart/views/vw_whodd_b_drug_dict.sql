-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329995696 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_b_drug_dict.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_b_drug_dict.sql:null:50be0e0a68d0c83a7a73c99f5c269eb4a2615a3e:create

create or replace force editionable view interface_datamart.vw_whodd_b_drug_dict (
    whodd_b_drug_dict_id,
    whodd_b_version_id,
    drug_record_number,
    seq_num1,
    seq_num2,
    check_digit,
    designation,
    reference_year,
    reference_code,
    company_code,
    numb_ingredients,
    salt_code,
    year_quarter,
    drug_name,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_b_drug_dict_id,
        src.whodd_b_version_id,
        src.drug_record_number,
        src.seq_num1,
        src.seq_num2,
        src.check_digit,
        src.designation,
        src.reference_year,
        src.reference_code,
        src.company_code,
        src.numb_ingredients,
        src.salt_code,
        src.year_quarter,
        src.drug_name,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_b_drug_dict src;

