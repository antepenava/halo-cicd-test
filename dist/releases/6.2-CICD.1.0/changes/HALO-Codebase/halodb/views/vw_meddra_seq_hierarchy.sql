-- liquibase formatted sql
-- changeset HALODB:1764329924122 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_seq_hierarchy.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_seq_hierarchy.sql:null:fd0742251df2361e551b7e67da3a3087e66925a6:create

create or replace force editionable view halodb.vw_meddra_seq_hierarchy (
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
    last_modified_date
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
        src.last_modified_date
    from
        halodb.meddra_seq_hierarchy src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

