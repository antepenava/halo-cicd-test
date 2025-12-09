-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329972971 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_imdrf_map_meddra.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_imdrf_map_meddra.sql:null:cc258a272d6e20d7a0d297a6269f5ca509af0496:create

create or replace force editionable view interface_datamart.vw_imdrf_map_meddra (
    created_date,
    imdrf_code,
    meddra_code,
    modified_date,
    nullified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.created_date,
        src.imdrf_code,
        src.meddra_code,
        src.modified_date,
        src.nullified_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_imdrf_map_meddra src;

