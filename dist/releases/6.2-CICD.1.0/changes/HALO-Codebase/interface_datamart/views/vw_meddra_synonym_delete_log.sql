-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329982120 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_synonym_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_synonym_delete_log.sql:null:0227a638e56f20ba910aff32df50ac9e4d562a79:create

create or replace force editionable view interface_datamart.vw_meddra_synonym_delete_log (
    pk,
    meddra_synonym_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_synonym_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_synonym_delete_log src;

