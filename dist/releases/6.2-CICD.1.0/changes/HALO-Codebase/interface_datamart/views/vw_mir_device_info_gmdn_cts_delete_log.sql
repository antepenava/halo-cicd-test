-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329984250 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_device_info_gmdn_cts_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_device_info_gmdn_cts_delete_log.sql:null:74eb1874f7d19eee4cf3e49d6ed1bfd22463a858:create

create or replace force editionable view interface_datamart.vw_mir_device_info_gmdn_cts_delete_log (
    pk,
    mir_device_info_gmdn_cts_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_device_info_gmdn_cts_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_device_info_gmdn_cts_delete_log src;

