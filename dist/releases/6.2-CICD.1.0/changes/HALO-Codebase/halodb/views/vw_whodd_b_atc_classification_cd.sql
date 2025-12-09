-- liquibase formatted sql
-- changeset HALODB:1764329942288 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_b_atc_classification_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_b_atc_classification_cd.sql:null:e082d6a93443a6a5e77c5078148b82fffeb1b770:create

create or replace force editionable view halodb.vw_whodd_b_atc_classification_cd (
    whodd_b_atc_classification_cd_id,
    whodd_b_old_version_id,
    whodd_b_new_version_id,
    drug_record_number,
    seq_num1,
    seq_num2,
    atc_code,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_b_atc_classification_cd_id,
        src.whodd_b_old_version_id,
        src.whodd_b_new_version_id,
        src.drug_record_number,
        src.seq_num1,
        src.seq_num2,
        src.atc_code,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_b_atc_classification_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

