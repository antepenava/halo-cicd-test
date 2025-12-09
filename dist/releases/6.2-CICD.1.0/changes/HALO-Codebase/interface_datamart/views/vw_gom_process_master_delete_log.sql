-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329965568 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_process_master_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_process_master_delete_log.sql:null:250c4baed38f41a81b5ef297e3904908e53a2a9f:create

create or replace force editionable view interface_datamart.vw_gom_process_master_delete_log (
    pk,
    gom_process_master_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_process_master_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_process_master_delete_log src;

