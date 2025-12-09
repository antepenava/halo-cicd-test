-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329979140 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_hlt_pref_comp.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_hlt_pref_comp.sql:null:b42da2b262e5e550a5dc18c322a56da776cfbd66:create

create or replace force editionable view interface_datamart.vw_meddra_hlt_pref_comp (
    meddra_hlt_pref_comp_id,
    meddra_version,
    language_code,
    hlt_code,
    pt_code,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_hlt_pref_comp_id,
        src.meddra_version,
        src.language_code,
        src.hlt_code,
        src.pt_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_hlt_pref_comp src;

