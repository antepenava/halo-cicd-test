-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329982500 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_x_collection_delete_log.sql:null:481ecfea6edacbd19af9cf3c93a9b060dc5a352e:create

create or replace force editionable view interface_datamart.vw_meddra_x_collection_delete_log (
    pk,
    meddra_x_collection_id,
    collection_id,
    collection_revision,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_x_collection_id,
        src.collection_id,
        src.collection_revision,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_x_collection_delete_log src;

