-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329982433 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_x_collection.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_x_collection.sql:null:12f26f15cda1c0519ef7d8b7b5b210a528cfe3ac:create

create or replace force editionable view interface_datamart.vw_meddra_x_collection (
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
    last_modified_date,
    source_rowid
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
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_x_collection src;

