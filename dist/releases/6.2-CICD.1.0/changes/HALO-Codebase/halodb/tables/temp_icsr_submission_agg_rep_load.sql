-- liquibase formatted sql
-- changeset HALODB:1764329718582 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\temp_icsr_submission_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/tables/temp_icsr_submission_agg_rep_load.sql:null:13e3c899f62b7e73918375c112fbc562d18659ef:create

create table halodb.temp_icsr_submission_agg_rep_load (
    master_id                        number not null enable,
    revision                         number not null enable,
    entity_id                        number not null enable,
    submission_workflow              varchar2(1000 char),
    submission_workflow_state        varchar2(1000 char),
    incident_master_id               number,
    incident_revision                number,
    incident_assigned_user           varchar2(1000 char),
    incident_sender_unique_report_id varchar2(1000 char),
    incident_sender_wwucid           varchar2(1000 char),
    incident_causality_assessment    varchar2(1000 char),
    incident_workflow_id             number,
    incident_workflow                varchar2(1000 char),
    icsr_wf_task_instance_taskid     number,
    icsr_wf_task_name                varchar2(1000 char)
);

alter table halodb.temp_icsr_submission_agg_rep_load
    add constraint pk_temp_icsr_submission_agg_rep_load
        primary key ( master_id,
                      revision,
                      entity_id )
            using index enable;

