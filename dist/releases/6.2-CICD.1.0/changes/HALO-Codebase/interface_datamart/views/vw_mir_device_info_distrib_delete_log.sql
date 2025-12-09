-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329984140 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_device_info_distrib_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_device_info_distrib_delete_log.sql:null:7e825e2ce24cbf09aaf652069cd4e0c49f84bbc1:create

create or replace force editionable view interface_datamart.vw_mir_device_info_distrib_delete_log (
    pk,
    mir_device_info_distrib_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_device_info_distrib_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_device_info_distrib_delete_log src;

