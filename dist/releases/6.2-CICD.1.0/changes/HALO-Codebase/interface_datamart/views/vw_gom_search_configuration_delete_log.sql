-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329967850 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_search_configuration_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_search_configuration_delete_log.sql:null:c3d0d2501e206a975159adca236002611d04a16c:create

create or replace force editionable view interface_datamart.vw_gom_search_configuration_delete_log (
    pk,
    gom_search_configuration_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_search_configuration_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_search_configuration_delete_log src;

