-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329960410 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_duplicate_search_results.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_duplicate_search_results.sql:null:99714f93f329c1f5ec68ca3f6e4a9b11e7e04d12:create

create or replace force editionable view interface_datamart.vw_gom_duplicate_search_results (
    fu_master_id,
    master_orgentity_id,
    workflow_id,
    master_id,
    keywords,
    master_coreprocess,
    master_title,
    orgentity,
    percentage,
    territory,
    type,
    updated,
    workflow,
    source_rowid
) as
    select
        src.fu_master_id,
        src.master_orgentity_id,
        src.workflow_id,
        src.master_id,
        src.keywords,
        src.master_coreprocess,
        src.master_title,
        src.orgentity,
        src.percentage,
        src.territory,
        src.type,
        src.updated,
        src.workflow,
        src.rowid as source_rowid
    from
        halodb.vw_gom_duplicate_search_results src;

