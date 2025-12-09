-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329956184 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gmdn_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gmdn_x_collection_delete_log.sql:null:5d365241bb13ebc96eab2a851ca0fa65d5033659:create

create or replace force editionable view interface_datamart.vw_gmdn_x_collection_delete_log (
    pk,
    gmdn_x_collection_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gmdn_x_collection_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gmdn_x_collection_delete_log src;

