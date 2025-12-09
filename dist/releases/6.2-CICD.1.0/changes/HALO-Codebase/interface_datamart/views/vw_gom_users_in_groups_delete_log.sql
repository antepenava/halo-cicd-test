-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329969514 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_users_in_groups_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_users_in_groups_delete_log.sql:null:dd0b0fd0a9aa2bb3f1504d8f79dfa74fea49d78f:create

create or replace force editionable view interface_datamart.vw_gom_users_in_groups_delete_log (
    pk,
    gom_users_in_groups_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_users_in_groups_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_users_in_groups_delete_log src;

