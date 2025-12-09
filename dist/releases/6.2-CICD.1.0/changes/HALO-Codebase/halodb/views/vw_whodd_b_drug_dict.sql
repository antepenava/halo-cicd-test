-- liquibase formatted sql
-- changeset HALODB:1764329942662 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_b_drug_dict.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_b_drug_dict.sql:null:798bdf7abbccdc8f8bf8b4980f3a3d23504d9f89:create

create or replace force editionable view halodb.vw_whodd_b_drug_dict (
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
    last_modified_date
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
        src.last_modified_date
    from
        halodb.whodd_b_drug_dict src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

