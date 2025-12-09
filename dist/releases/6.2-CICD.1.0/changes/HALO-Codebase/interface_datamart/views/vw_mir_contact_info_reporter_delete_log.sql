-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329983157 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_contact_info_reporter_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_contact_info_reporter_delete_log.sql:null:f231e8771b4a197bef1aee0b65321767d9747f5d:create

create or replace force editionable view interface_datamart.vw_mir_contact_info_reporter_delete_log (
    pk,
    mir_contact_info_reporter_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_contact_info_reporter_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_contact_info_reporter_delete_log src;

