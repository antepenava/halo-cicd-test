-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329957787 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_collection_x_prd_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_collection_x_prd_delete_log.sql:null:535b430d9618108bc6f8c0db424d8b4769656da1:create

create or replace force editionable view interface_datamart.vw_gom_collection_x_prd_delete_log (
    pk,
    gom_collection_x_prd_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_collection_x_prd_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_collection_x_prd_delete_log src;

