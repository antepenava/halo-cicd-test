-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329978617 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_hierarchy_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_hierarchy_delete_log.sql:null:97d446ccee83aec24cf9868fd03838b13b586dbb:create

create or replace force editionable view interface_datamart.vw_meddra_hierarchy_delete_log (
    pk,
    meddra_hierarchy_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_hierarchy_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_hierarchy_delete_log src;

