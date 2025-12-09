-- liquibase formatted sql
-- changeset HALODB:1764329947633 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_sdg_atc_preferred.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_sdg_atc_preferred.sql:null:5f15cdf3edd5c7f56dc6dbc4b22d3c299310ce3f:create

create or replace force editionable view halodb.vw_whodd_sdg_atc_preferred (
    whodd_sdg_atc_preferred_id,
    whodd_sdg_version_id,
    drug_record_num,
    seq_num1,
    seq_num2,
    atc_lx_id,
    atc_text,
    official_atc_code,
    language_code,
    last_modified_date
) as
    select
        src.whodd_sdg_atc_preferred_id,
        src.whodd_sdg_version_id,
        src.drug_record_num,
        src.seq_num1,
        src.seq_num2,
        src.atc_lx_id,
        src.atc_text,
        src.official_atc_code,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_sdg_atc_preferred src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

