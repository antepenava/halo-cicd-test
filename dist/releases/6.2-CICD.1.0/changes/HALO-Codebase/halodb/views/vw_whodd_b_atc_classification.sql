-- liquibase formatted sql
-- changeset HALODB:1764329942209 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_b_atc_classification.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_b_atc_classification.sql:null:d6f167307e3aebc49f204f1d56fa301e324a4ea5:create

create or replace force editionable view halodb.vw_whodd_b_atc_classification (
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
    last_modified_date
) as
    select
        src.whodd_b_atc_classification_id,
        src.whodd_b_version_id,
        src.drug_record_number,
        src.seq_num1,
        src.seq_num2,
        src.check_digit,
        src.atc_code,
        src.year_quarter,
        src.official_atc_code,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_b_atc_classification src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

