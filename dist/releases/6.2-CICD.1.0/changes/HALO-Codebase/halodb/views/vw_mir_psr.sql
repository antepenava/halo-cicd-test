-- liquibase formatted sql
-- changeset HALODB:1764329930657 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_psr.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_psr.sql:null:bd2cb3a69ed8fddba768018a540a89904d913e14:create

create or replace force editionable view halodb.vw_mir_psr (
    mir_psr_id,
    master_id,
    revision,
    mir_psr_type_id,
    stage_based_on_id,
    created_date,
    submission_date,
    period_from,
    period_to,
    contact_first_name,
    contact_last_name,
    contact_email,
    device_model,
    manufacturer,
    rationale_type_id,
    fsca_mfr_internal_num,
    fsca_eudamed_num,
    dsvg_ref,
    mir_based_rationale,
    mir_psr_imdrf_codes,
    imdrf_missing_narrative,
    requested_frequency,
    requested_frequency_rationale,
    important_change,
    important_change_rationale,
    mfr_analysis_changes,
    relevant_documentation_att,
    gmdn_code,
    psr_ref_num,
    last_modified_date
) as
    select
        mir_psr_id,
        master_id,
        revision,
        mir_psr_type_id,
        stage_based_on_id,
        created_date,
        submission_date,
        period_from,
        period_to,
        contact_first_name,
        contact_last_name,
        contact_email,
        device_model,
        manufacturer,
        rationale_type_id,
        fsca_mfr_internal_num,
        fsca_eudamed_num,
        dsvg_ref,
        mir_based_rationale,
        mir_psr_imdrf_codes,
        imdrf_missing_narrative,
        requested_frequency,
        requested_frequency_rationale,
        important_change,
        important_change_rationale,
        mfr_analysis_changes,
        relevant_documentation_att,
        gmdn_code,
        psr_ref_num,
        last_modified_date
    from
        halodb.mir_psr
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

