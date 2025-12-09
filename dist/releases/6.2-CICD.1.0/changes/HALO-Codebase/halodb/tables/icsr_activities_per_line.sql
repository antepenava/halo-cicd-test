-- liquibase formatted sql
-- changeset HALODB:1764329680183 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\icsr_activities_per_line.sql
-- sqlcl_snapshot src/database/halodb/tables/icsr_activities_per_line.sql:null:feec70ddfb3c6349169da106c49fa50e6d4673c2:create

create table halodb.icsr_activities_per_line (
    incident_master_id            number,
    master_orgentity_id           varchar2(4000 char),
    record_revision               number,
    assigned_user                 varchar2(4000 char),
    workflow                      varchar2(4000 char),
    incident_priority             number,
    action_master_id              number,
    current_workflow_state        varchar2(4000 char),
    action_argus_case_num         number,
    action_argus_sequence_number  number,
    action_group_id_d             varchar2(4000 char),
    action_type_id_d              varchar2(4000 char),
    action_assigned_user          varchar2(4000 char),
    action_status_id_d            varchar2(4000 char),
    action_description            varchar2(4000 char),
    action_open_date              varchar2(4000 char),
    action_due_date               varchar2(4000 char),
    action_completion_date        varchar2(4000 char),
    action_last_updated           varchar2(4000 char),
    incident_seriousness          varchar2(4000 char),
    incident_causality_assessment varchar2(4000 char),
    incident_listedness_d         varchar2(4000 char),
    incident_event_meddra_llt_d   varchar2(4000 char),
    incident_study_type           varchar2(4000 char),
    incident_study_number         varchar2(4000 char),
    susar_d                       varchar2(4000 char),
    incident_report_type          varchar2(4000 char),
    incident_seriousness_d1       varchar2(4000 char),
    action_entity_id              number,
    record_created_date           timestamp(6),
    record_modified_date          timestamp(6)
);

alter table halodb.icsr_activities_per_line
    add constraint pk_icsr_activity_per_line
        primary key ( incident_master_id,
                      record_revision,
                      action_entity_id,
                      action_master_id )
            using index enable;

