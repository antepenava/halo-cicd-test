-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329998065 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_sdg_atc_preferred.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_sdg_atc_preferred.sql:null:b50c51cc2f604cbf85a9556493896d954a6476f9:create

create or replace force editionable view interface_datamart.vw_whodd_sdg_atc_preferred (
    whodd_sdg_atc_preferred_id,
    whodd_sdg_version_id,
    atc_lx_id,
    drug_record_num,
    seq_num1,
    seq_num2,
    atc_text,
    official_atc_code,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_sdg_atc_preferred_id,
        src.whodd_sdg_version_id,
        src.atc_lx_id,
        src.drug_record_num,
        src.seq_num1,
        src.seq_num2,
        src.atc_text,
        src.official_atc_code,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_sdg_atc_preferred src;

