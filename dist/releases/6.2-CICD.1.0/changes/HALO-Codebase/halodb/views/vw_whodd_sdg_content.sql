-- liquibase formatted sql
-- changeset HALODB:1764329947848 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_sdg_content.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_sdg_content.sql:null:56f2cc78f605bf11fc6acaf13aff20b2be539e2d:create

create or replace force editionable view halodb.vw_whodd_sdg_content (
    whodd_sdg_content_id,
    whodd_sdg_version_id,
    drug_record_num,
    seq_num1,
    seq_num2,
    drug_code,
    drug_name,
    group_id,
    scope_lx_id,
    ing_count,
    version_first_entered,
    version_changed,
    language_code,
    last_modified_date
) as
    select
        src.whodd_sdg_content_id,
        src.whodd_sdg_version_id,
        src.drug_record_num,
        src.seq_num1,
        src.seq_num2,
        src.drug_record_num
        || ' '
        || seq_num1
        || ' '
        || seq_num2 as drug_code,
        src.drug_name,
        src.group_id,
        src.scope_lx_id,
        src.ing_count,
        src.version_first_entered,
        src.version_changed,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_sdg_content src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

