-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329985797 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_patient_info_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_patient_info_delete_log.sql:null:167f5f40ba2df2a018176f23c94c9aac6f57c4e2:create

create or replace force editionable view interface_datamart.vw_mir_patient_info_delete_log (
    pk,
    mir_patient_info_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_patient_info_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_patient_info_delete_log src;

