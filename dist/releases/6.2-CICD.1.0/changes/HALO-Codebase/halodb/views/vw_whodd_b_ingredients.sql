-- liquibase formatted sql
-- changeset HALODB:1764329942949 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_b_ingredients.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_b_ingredients.sql:null:68e65163dd19ff5b8a3552198ce916186bf0b275:create

create or replace force editionable view halodb.vw_whodd_b_ingredients (
    whodd_b_ingredients_id,
    whodd_b_version_id,
    drug_record_number,
    seq_num1,
    seq_num2,
    check_digit,
    cas_number,
    language_code,
    last_modified_date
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
        src.last_modified_date
    from
        halodb.whodd_b_ingredients src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

