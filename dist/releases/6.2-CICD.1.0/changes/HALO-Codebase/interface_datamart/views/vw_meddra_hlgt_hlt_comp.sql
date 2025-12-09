-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329978855 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_hlgt_hlt_comp.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_hlgt_hlt_comp.sql:null:10952eee6d0d74fc121b05ceef4973514b763ebe:create

create or replace force editionable view interface_datamart.vw_meddra_hlgt_hlt_comp (
    meddra_hlgt_hlt_comp_id,
    meddra_version,
    language_code,
    hlgt_code,
    hlt_code,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_hlgt_hlt_comp_id,
        src.meddra_version,
        src.language_code,
        src.hlgt_code,
        src.hlt_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_hlgt_hlt_comp src;

