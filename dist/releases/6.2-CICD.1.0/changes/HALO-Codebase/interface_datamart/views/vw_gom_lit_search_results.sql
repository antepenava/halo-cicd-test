-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329962576 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_lit_search_results.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_lit_search_results.sql:null:ab9a792104b1ebabe1d09f1627e9a647ff5cb8ee:create

create or replace force editionable view interface_datamart.vw_gom_lit_search_results (
    gom_lit_search_results_id,
    master_id,
    created,
    updated,
    payload,
    status,
    source_rowid
) as
    select
        src.id    as gom_lit_search_results_id,
        src.master_id,
        src.created,
        src.updated,
        src.payload,
        src.status,
        src.rowid as source_rowid
    from
        halodb.vw_gom_lit_search_results src;

