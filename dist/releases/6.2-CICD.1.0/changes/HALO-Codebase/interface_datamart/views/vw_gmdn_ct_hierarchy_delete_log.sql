-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329955782 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gmdn_ct_hierarchy_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gmdn_ct_hierarchy_delete_log.sql:null:ec13a8e700a87f66e7c319412f89e00027707d15:create

create or replace force editionable view interface_datamart.vw_gmdn_ct_hierarchy_delete_log (
    pk,
    gmdn_ct_hierarchy_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gmdn_ct_hierarchy_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gmdn_ct_hierarchy_delete_log src;

