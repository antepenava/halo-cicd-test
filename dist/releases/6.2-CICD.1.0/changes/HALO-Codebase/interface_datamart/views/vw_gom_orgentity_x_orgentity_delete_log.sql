-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329964680 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_orgentity_x_orgentity_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_orgentity_x_orgentity_delete_log.sql:null:18ac32d5529c7604df0bfb72ac691c4e300b1a5f:create

create or replace force editionable view interface_datamart.vw_gom_orgentity_x_orgentity_delete_log (
    pk,
    gom_orgentity_x_orgentity_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_orgentity_x_orgentity_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_orgentity_x_orgentity_delete_log src;

