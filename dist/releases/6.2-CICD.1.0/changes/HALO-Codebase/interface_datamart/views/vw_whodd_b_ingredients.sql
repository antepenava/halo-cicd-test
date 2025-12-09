-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329995840 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_b_ingredients.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_b_ingredients.sql:null:fea0bfd25dff3615f99a76b1335c29a40b2f335b:create

create or replace force editionable view interface_datamart.vw_whodd_b_ingredients (
    whodd_b_ingredients_id,
    whodd_b_version_id,
    drug_record_number,
    seq_num1,
    seq_num2,
    check_digit,
    cas_number,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_b_ingredients_id,
        src.whodd_b_version_id,
        src.drug_record_number,
        src.seq_num1,
        src.seq_num2,
        src.check_digit,
        src.cas_number,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_b_ingredients src;

