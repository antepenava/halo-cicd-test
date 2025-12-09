-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329978541 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_hierarchy.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_hierarchy.sql:null:1b77ab8981c3a7a54ea1532d7002c50e1bfaf89e:create

create or replace force editionable view interface_datamart.vw_meddra_hierarchy (
    meddra_hierarchy_id,
    meddra_version,
    language_code,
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
    comment_hierarchy,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_hierarchy_id,
        src.meddra_version,
        src.language_code,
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
        src.comment_hierarchy,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_hierarchy src;

