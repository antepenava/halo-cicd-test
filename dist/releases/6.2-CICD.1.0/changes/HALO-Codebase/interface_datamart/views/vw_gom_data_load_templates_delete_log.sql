-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329959056 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_data_load_templates_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_data_load_templates_delete_log.sql:null:8f1f182e3c883724aba35bf197ad7b90d443370f:create

create or replace force editionable view interface_datamart.vw_gom_data_load_templates_delete_log (
    pk,
    gom_data_load_templates_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_data_load_templates_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_data_load_templates_delete_log src;

