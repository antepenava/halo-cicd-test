-- liquibase formatted sql
-- changeset HALODB:1764329931303 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_sae.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_sae.sql:null:8252d599d8a1927d216f0453b7d95442a390a9f9:create

create or replace force editionable view halodb.vw_mir_sae (
    mir_sae_id,
    master_id,
    revision,
    status,
    subject_id,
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
    sae_batch_id,
    last_modified_date,
    device_deficiency
) as
    select
        mir_sae_id,
        master_id,
        revision,
        status,
        subject_id,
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
        sae_batch_id,
        last_modified_date,
        device_deficiency
    from
        halodb.mir_sae src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

