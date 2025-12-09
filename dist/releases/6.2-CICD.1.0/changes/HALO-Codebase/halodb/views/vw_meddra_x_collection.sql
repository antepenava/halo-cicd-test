-- liquibase formatted sql
-- changeset HALODB:1764329926339 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_x_collection.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_x_collection.sql:null:1e2e945e7fbe7df5eb0c232db2409904a59376a8:create

create or replace force editionable view halodb.vw_meddra_x_collection (
    meddra_x_collection_id,
    collection_id,
    collection_revision,
    meddra_version,
    language_code,
    meddra_soc_code,
    meddra_hlgt_code,
    meddra_hlt_code,
    meddra_pt_code,
    meddra_llt_code,
    meddra_soc_name,
    meddra_hlgt_name,
    meddra_hlt_name,
    meddra_pt_name,
    meddra_llt_name,
    selection_type,
    indiv_scope,
    orig_from_lvl,
    orig_from_code,
    orig_from_category,
    orig_from_weight,
    last_modified_date
) as
    select
        src.meddra_x_collection_id,
        src.collection_id,
        src.collection_revision,
        src.meddra_version,
        src.language_code,
        src.meddra_soc_code,
        src.meddra_hlgt_code,
        src.meddra_hlt_code,
        src.meddra_pt_code,
        src.meddra_llt_code,
        src.meddra_soc_name,
        src.meddra_hlgt_name,
        src.meddra_hlt_name,
        src.meddra_pt_name,
        src.meddra_llt_name,
        src.selection_type,
        src.indiv_scope,
        src.orig_from_lvl,
        src.orig_from_code,
        src.orig_from_category,
        src.orig_from_weight,
        src.last_modified_date
    from
        halodb.meddra_x_collection src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

