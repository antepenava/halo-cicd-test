-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329957861 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_collection_x_prd_flat.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_collection_x_prd_flat.sql:null:5fcb5639df354a512c413a3fe0f6bf075644cc06:create

create or replace force editionable view interface_datamart.vw_gom_collection_x_prd_flat (
    gom_collection_x_prd_flat_id,
    gom_collection_x_prd_id,
    master_id,
    revision,
    indiv_scope,
    orig_code,
    orig_level,
    selection_type,
    who_drug_code,
    last_modified_date,
    source_rowid
) as
    select
        src.gom_collection_x_prd_flat_id,
        src.gom_collection_x_prd_id,
        src.master_id,
        src.revision,
        src.indiv_scope,
        src.orig_code,
        src.orig_level,
        src.selection_type,
        src.who_drug_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_collection_x_prd_flat src;

