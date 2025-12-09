-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329980228 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_seq_hierarchy.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_seq_hierarchy.sql:null:78c1877c610f79b1f2dbed73f627f5fb7db086e2:create

create or replace force editionable view interface_datamart.vw_meddra_seq_hierarchy (
    meddra_seq_hierarchy_id,
    meddra_version,
    language_code,
    md_version_date,
    md_action_code,
    md_mod_fld_num,
    pt_code,
    hlt_code,
    hlgt_code,
    soc_code,
    pt_name,
    hlt_name,
    hlgt_name,
    soc_name,
    soc_abbrev,
    pt_soc_code,
    primary_soc_flag,
    gender_specific_flag,
    comment_seq_hierarchy,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_seq_hierarchy_id,
        src.meddra_version,
        src.language_code,
        src.md_version_date,
        src.md_action_code,
        src.md_mod_fld_num,
        src.pt_code,
        src.hlt_code,
        src.hlgt_code,
        src.soc_code,
        src.pt_name,
        src.hlt_name,
        src.hlgt_name,
        src.soc_name,
        src.soc_abbrev,
        src.pt_soc_code,
        src.primary_soc_flag,
        src.gender_specific_flag,
        src.comment_seq_hierarchy,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_seq_hierarchy src;

