-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329979216 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_hlt_pref_comp_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_hlt_pref_comp_delete_log.sql:null:40bf16ff6a91344a3a184208febfc39afd836046:create

create or replace force editionable view interface_datamart.vw_meddra_hlt_pref_comp_delete_log (
    pk,
    meddra_hlt_pref_comp_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_hlt_pref_comp_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_hlt_pref_comp_delete_log src;

