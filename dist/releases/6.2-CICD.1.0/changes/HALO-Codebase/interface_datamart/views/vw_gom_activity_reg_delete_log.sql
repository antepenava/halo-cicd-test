-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329956381 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_activity_reg_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_activity_reg_delete_log.sql:null:b847e99a267277b5d60db38af10aa9714d79669d:create

create or replace force editionable view interface_datamart.vw_gom_activity_reg_delete_log (
    pk,
    gom_activity_reg_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_activity_reg_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_activity_reg_delete_log src;

