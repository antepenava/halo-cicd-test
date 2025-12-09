-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329985062 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_mfr_investigation.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_mfr_investigation.sql:null:2f4bd8af807cc900e4987c2d05b5c29aedf4e230:create

create or replace force editionable view interface_datamart.vw_mir_mfr_investigation (
    mir_mfr_investigation_id,
    mir_similar_incidents_id,
    master_id,
    revision,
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
    created_date,
    internal_outcome,
    internal_outcome_notes,
    mfr_why_not_reportable,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_mfr_investigation_id,
        src.mir_similar_incidents_id,
        src.master_id,
        src.revision,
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
        src.created_date,
        src.internal_outcome,
        src.internal_outcome_notes,
        src.mfr_why_not_reportable,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_mfr_investigation src;

