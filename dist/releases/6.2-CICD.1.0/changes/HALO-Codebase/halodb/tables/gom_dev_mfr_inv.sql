-- liquibase formatted sql
-- changeset HALODB:1764329647945 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_dev_mfr_inv.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_dev_mfr_inv.sql:null:cdd7e0de015ccc56d349fbcd6d5c84e99e5bec1e:create

create table halodb.gom_dev_mfr_inv (
    gom_dev_mfr_inv_id                         number default halo.seq_gom_dev_mfr_inv_pk.nextval not null enable,
    gom_e2br3_g_k_device_id                    number,
    initial_correc_action_narrative            clob,
    further_investigation_narrative            clob,
    root_cause_confirmed                       varchar2(5 char),
    risk_reviewed_flag                         varchar2(5 char),
    rationale_no_review                        varchar2(4000 char),
    risk_adequate_flag                         varchar2(5 char),
    risk_results                               varchar2(4000 char),
    imdrf_missing_code_cause_inv_narrative     clob,
    imdrf_missing_comp_codes_narrative         clob,
    corrective_action_narrative                clob,
    corrective_action_schedule_narrative       clob,
    final_comments_narrative                   clob,
    root_causes                                clob,
    master_id                                  number not null enable,
    revision                                   number not null enable,
    internal_outcome                           varchar2(255 char),
    internal_outcome_notes                     clob,
    prelim_analysis                            clob,
    reason_non_eval                            varchar2(4000 char),
    other_reason_non_eval                      varchar2(4000 char),
    corrective_action                          varchar2(4000 char),
    dev_eval_by_mfr                            number,
    investigation_completed_flag               number(1, 0),
    ptc_id_device                              varchar2(400 char),
    proc_causality_reported                    number,
    proc_causality_company                     number,
    reportable_malfunction_flag                number(1, 0),
    intervention_required_flag                 number(1, 0),
    ptc_flag                                   number(1, 0),
    last_modified_date                         timestamp(6) default current_timestamp not null enable,
    created_date                               timestamp(6) default current_timestamp not null enable,
    entity_id                                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    why_not_reportable                         clob,
    seq_num                                    number,
    prelim_analysis_local                      clob,
    initial_correc_action_narrative_local      clob,
    further_investigation_narrative_local      clob,
    corrective_action_local                    varchar2(4000 char),
    corrective_action_narrative_local          clob,
    corrective_action_schedule_narrative_local clob,
    root_causes_local                          clob,
    why_not_reportable_local                   clob,
    rationale_no_review_local                  varchar2(4000 char),
    risk_results_local                         varchar2(4000 char),
    reason_non_eval_local                      varchar2(4000 char),
    other_reason_non_eval_local                varchar2(4000 char),
    internal_outcome_notes_local               clob,
    final_comments_narrative_local             clob
);

create unique index halodb.idx_gom_dev_mfr_inv_pk on
    halodb.gom_dev_mfr_inv (
        gom_dev_mfr_inv_id
    );

alter table halodb.gom_dev_mfr_inv
    add constraint cns_gom_dev_mfr_inv_pk
        primary key ( gom_dev_mfr_inv_id )
            using index halodb.idx_gom_dev_mfr_inv_pk enable;

