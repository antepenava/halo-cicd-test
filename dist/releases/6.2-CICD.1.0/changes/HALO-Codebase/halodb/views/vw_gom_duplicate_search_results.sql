-- liquibase formatted sql
-- changeset HALODB:1764329892104 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_duplicate_search_results.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_duplicate_search_results.sql:null:eace1c9939bd093709b9dd2e55956aa0ebe00c9d:create

create or replace force editionable view halodb.vw_gom_duplicate_search_results (
    gom_duplicate_search_results_id,
    percentage,
    master_id,
    workflow,
    master_title,
    orgentity,
    master_orgentity_id,
    master_coreprocess,
    territory,
    type,
    keywords,
    fu_master_id,
    workflow_id,
    updated,
    entity_id
) as
    select
        src.gom_duplicate_search_results_id,
        src.percentage,
        src.master_id,
        src.workflow,
        src.master_title,
        src.orgentity,
        src.master_orgentity_id,
        src.master_coreprocess,
        src.territory,
        src.type,
        src.keywords,
        src.fu_master_id,
        src.workflow_id,
        src.updated,
        src.entity_id
    from
        halodb.gom_duplicate_search_results src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

