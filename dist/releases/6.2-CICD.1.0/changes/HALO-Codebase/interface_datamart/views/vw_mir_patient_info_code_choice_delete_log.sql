-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329985743 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_patient_info_code_choice_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_patient_info_code_choice_delete_log.sql:null:3036c109776d307bb8b2602dc385ae78c8c51c85:create

create or replace force editionable view interface_datamart.vw_mir_patient_info_code_choice_delete_log (
    pk,
    mir_patient_info_code_choice_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_patient_info_code_choice_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_patient_info_code_choice_delete_log src;

