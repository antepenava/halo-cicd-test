-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329986477 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_sae.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_sae.sql:null:e7907af815856c441352ab4a9cde2cbb474467ab:create

create or replace force editionable view interface_datamart.vw_mir_sae (
    mir_sae_id,
    subject_id,
    sae_batch_id,
    master_id,
    revision,
    status,
    country_code,
    sae_dd,
    event_classification,
    procedure_sponsor_assessment,
    procedure_inv_assessment,
    device_sponsor_assessment,
    device_inv_assessment,
    unanticipated_sade,
    investigation_arm,
    event_status,
    event_resolution_date,
    sae_id_code,
    patient_onset_age,
    device_deficiency,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_sae_id,
        src.subject_id,
        src.sae_batch_id,
        src.master_id,
        src.revision,
        src.status,
        src.country_code,
        src.sae_dd,
        src.event_classification,
        src.procedure_sponsor_assessment,
        src.procedure_inv_assessment,
        src.device_sponsor_assessment,
        src.device_inv_assessment,
        src.unanticipated_sade,
        src.investigation_arm,
        src.event_status,
        src.event_resolution_date,
        src.sae_id_code,
        src.patient_onset_age,
        src.device_deficiency,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_sae src;

