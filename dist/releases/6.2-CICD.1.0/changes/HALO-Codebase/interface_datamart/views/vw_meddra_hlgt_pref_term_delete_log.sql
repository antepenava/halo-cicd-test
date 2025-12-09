-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329979069 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_hlgt_pref_term_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_hlgt_pref_term_delete_log.sql:null:9bf76b6e28e8be473b9e6194f506648bb76bc638:create

create or replace force editionable view interface_datamart.vw_meddra_hlgt_pref_term_delete_log (
    pk,
    meddra_hlgt_pref_term_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_hlgt_pref_term_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_hlgt_pref_term_delete_log src;

