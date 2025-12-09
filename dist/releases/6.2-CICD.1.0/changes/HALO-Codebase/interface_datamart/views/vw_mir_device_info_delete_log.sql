-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329984026 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_device_info_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_device_info_delete_log.sql:null:c5adc1d58e2ad25d93f73da9209ef880b2cfd899:create

create or replace force editionable view interface_datamart.vw_mir_device_info_delete_log (
    pk,
    mir_device_info_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_device_info_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_device_info_delete_log src;

