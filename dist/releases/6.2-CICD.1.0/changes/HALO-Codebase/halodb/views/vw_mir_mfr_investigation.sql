-- liquibase formatted sql
-- changeset HALODB:1764329929546 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_mfr_investigation.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_mfr_investigation.sql:null:2b16f91216bebc30b7dd74c6d2f96fa61e87a43b:create

create or replace force editionable view halodb.vw_mir_mfr_investigation (
    mir_mfr_investigation_id,
    mir_similar_incidents_id,
    mfr_prelim_analysis,
    mfr_initial_correc_action_narrative,
    further_investigation_narrative,
    root_cause_confirmed,
    risk_ass_reviewed,
    rationale_no_review,
    risk_ass_adequate,
    risk_ass_results,
    imdrf_missing_code_cause_inv_narrative,
    imdrf_missing_comp_codes_narrative,
    corrective_action_narrative,
    corrective_action_schedule_narrative,
    mfr_final_comments_narrative,
    root_causes,
    master_id,
    revision,
    created_date,
    internal_outcome,
    internal_outcome_notes,
    last_modified_date,
    mfr_why_not_reportable
) as
    select
        src.mir_mfr_investigation_id,
        src.mir_similar_incidents_id,
        src.mfr_prelim_analysis,
        src.mfr_initial_correc_action_narrative,
        src.further_investigation_narrative,
        src.root_cause_confirmed,
        src.risk_ass_reviewed,
        src.rationale_no_review,
        src.risk_ass_adequate,
        src.risk_ass_results,
        src.imdrf_missing_code_cause_inv_narrative,
        src.imdrf_missing_comp_codes_narrative,
        src.corrective_action_narrative,
        src.corrective_action_schedule_narrative,
        src.mfr_final_comments_narrative,
        src.root_causes,
        src.master_id,
        src.revision,
        src.created_date,
        src.internal_outcome,
        src.internal_outcome_notes,
        src.last_modified_date,
        src.mfr_why_not_reportable
    from
        halodb.mir_mfr_investigation src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

