-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329982996 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_clinical_event_info_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_clinical_event_info_delete_log.sql:null:560c817da1afea8dc693277243d8291e97d0bb9e:create

create or replace force editionable view interface_datamart.vw_mir_clinical_event_info_delete_log (
    pk,
    mir_clinical_event_info_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_clinical_event_info_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_clinical_event_info_delete_log src;

