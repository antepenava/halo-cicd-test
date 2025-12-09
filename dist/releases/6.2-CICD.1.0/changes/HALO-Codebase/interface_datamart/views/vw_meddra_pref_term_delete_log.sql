-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329979857 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_pref_term_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_pref_term_delete_log.sql:null:d351a61a374593d5f4b7f59b842777961ecdac40:create

create or replace force editionable view interface_datamart.vw_meddra_pref_term_delete_log (
    pk,
    meddra_pref_term_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_pref_term_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_pref_term_delete_log src;

