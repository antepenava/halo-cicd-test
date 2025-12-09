-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329998137 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_sdg_content.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_sdg_content.sql:null:e8c8cd48a3df16442930a762a140864ba18b3816:create

create or replace force editionable view interface_datamart.vw_whodd_sdg_content (
    whodd_sdg_content_id,
    whodd_sdg_version_id,
    group_id,
    scope_lx_id,
    drug_record_num,
    seq_num1,
    seq_num2,
    drug_code,
    drug_name,
    ing_count,
    version_first_entered,
    version_changed,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_sdg_content_id,
        src.whodd_sdg_version_id,
        src.group_id,
        src.scope_lx_id,
        src.drug_record_num,
        src.seq_num1,
        src.seq_num2,
        src.drug_code,
        src.drug_name,
        src.ing_count,
        src.version_first_entered,
        src.version_changed,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_sdg_content src;

