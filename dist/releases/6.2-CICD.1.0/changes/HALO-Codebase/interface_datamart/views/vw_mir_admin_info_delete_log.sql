-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329982667 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_admin_info_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_admin_info_delete_log.sql:null:9355a5254ffa1f19c8c0ccbac4a7ecdd0e66a5e3:create

create or replace force editionable view interface_datamart.vw_mir_admin_info_delete_log (
    pk,
    mir_admin_info_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_admin_info_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_admin_info_delete_log src;

