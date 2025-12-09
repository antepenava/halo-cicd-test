-- liquibase formatted sql
-- changeset HALODB:1764329929077 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_incident.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_incident.sql:null:d8553e7e61b31cf1d5eb273fee9a11906c7f1c1e:create

create or replace force editionable view halodb.vw_mir_incident (
    mir_incident_id,
    mir_admin_info_id,
    mir_device_info_id,
    mir_mfr_investigation_id,
    mir_patient_info_id,
    mir_clinical_event_info_id,
    mir_initial_reporter_info_id,
    mir_fsca_id,
    mir_trend_id,
    master_id,
    revision,
    version,
    creation_date,
    form_language,
    additional_comments_narrative,
    created_date,
    mir_psr_id,
    last_modified_date
) as
    select
        mir_incident_id,
        mir_admin_info_id,
        mir_device_info_id,
        mir_mfr_investigation_id,
        mir_patient_info_id,
        mir_clinical_event_info_id,
        mir_initial_reporter_info_id,
        mir_fsca_id,
        mir_trend_id,
        master_id,
        revision,
        version,
        creation_date,
        form_language,
        additional_comments_narrative,
        created_date,
        mir_psr_id,
        last_modified_date
    from
        halodb.mir_incident src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

