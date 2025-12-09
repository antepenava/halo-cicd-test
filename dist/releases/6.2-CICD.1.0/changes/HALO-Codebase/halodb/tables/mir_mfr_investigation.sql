-- liquibase formatted sql
-- changeset HALODB:1764329700537 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_mfr_investigation.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_mfr_investigation.sql:null:6798a7ad92dd7b46da30e6a098468b4256434e85:create

create table halodb.mir_mfr_investigation (
    mir_mfr_investigation_id               number default halo.seq_mir_mfr_investigation_pk.nextval not null enable,
    mir_similar_incidents_id               number,
    mfr_initial_correc_action_narrative    clob,
    further_investigation_narrative        clob,
    root_cause_confirmed                   varchar2(5 char),
    risk_ass_reviewed                      varchar2(5 char),
    rationale_no_review                    varchar2(4000 char),
    risk_ass_adequate                      varchar2(5 char),
    risk_ass_results                       varchar2(4000 char),
    imdrf_missing_code_cause_inv_narrative clob,
    imdrf_missing_comp_codes_narrative     clob,
    corrective_action_narrative            clob,
    corrective_action_schedule_narrative   clob,
    mfr_final_comments_narrative           clob,
    root_causes                            clob,
    master_id                              number not null enable,
    revision                               number not null enable,
    created_date                           timestamp(6) default current_timestamp,
    internal_outcome                       varchar2(255 char),
    internal_outcome_notes                 clob,
    last_modified_date                     timestamp(6) default current_timestamp not null enable,
    mfr_why_not_reportable                 clob,
    entity_id                              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    mfr_prelim_analysis                    clob
);

create unique index halodb.pk_mir_mfr_investigation on
    halodb.mir_mfr_investigation (
        mir_mfr_investigation_id
    );

alter table halodb.mir_mfr_investigation
    add constraint pk_mir_mfr_investigation
        primary key ( mir_mfr_investigation_id )
            using index halodb.pk_mir_mfr_investigation enable;

