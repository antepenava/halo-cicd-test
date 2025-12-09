-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329984676 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_incident.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_incident.sql:null:15c9f6da6c1415664500784da1c248ac136c9ead:create

create or replace force editionable view interface_datamart.vw_mir_incident (
    mir_incident_id,
    mir_admin_info_id,
    mir_device_info_id,
    mir_mfr_investigation_id,
    mir_patient_info_id,
    mir_clinical_event_info_id,
    mir_initial_reporter_info_id,
    mir_fsca_id,
    mir_trend_id,
    mir_psr_id,
    master_id,
    revision,
    version,
    creation_date,
    form_language,
    additional_comments_narrative,
    created_date,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_incident_id,
        src.mir_admin_info_id,
        src.mir_device_info_id,
        src.mir_mfr_investigation_id,
        src.mir_patient_info_id,
        src.mir_clinical_event_info_id,
        src.mir_initial_reporter_info_id,
        src.mir_fsca_id,
        src.mir_trend_id,
        src.mir_psr_id,
        src.master_id,
        src.revision,
        src.version,
        src.creation_date,
        src.form_language,
        src.additional_comments_narrative,
        src.created_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_incident src;

