-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329969215 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_usergroups_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_usergroups_delete_log.sql:null:98fc7aa30e824bac0c68a31b3281fb6ed3730400:create

create or replace force editionable view interface_datamart.vw_gom_usergroups_delete_log (
    pk,
    gom_usergroups_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_usergroups_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_usergroups_delete_log src;

