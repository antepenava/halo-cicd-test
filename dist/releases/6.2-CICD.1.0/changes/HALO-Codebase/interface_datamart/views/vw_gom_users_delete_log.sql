-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329969374 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_users_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_users_delete_log.sql:null:f844336ca95d3c4e759169caf3e6ab2564cb609a:create

create or replace force editionable view interface_datamart.vw_gom_users_delete_log (
    pk,
    gom_users_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_users_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_users_delete_log src;

