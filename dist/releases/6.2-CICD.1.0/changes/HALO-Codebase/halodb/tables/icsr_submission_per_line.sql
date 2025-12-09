-- liquibase formatted sql
-- changeset HALODB:1764329681946 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\icsr_submission_per_line.sql
-- sqlcl_snapshot src/database/halodb/tables/icsr_submission_per_line.sql:null:dbd1c5e37e01b2d92788b518aea251076cfba4e4:create

create table halodb.icsr_submission_per_line (
    master_id                                       number,
    revision                                        number,
    incident_master_orgentity_id                    varchar2(4000 char),
    submission_master_orgentity_id                  varchar2(4000 char),
    incident_master_id                              number,
    incident_revision                               number,
    submission_workflow                             varchar2(4000 char),
    entity_id                                       number,
    incident_workflow                               varchar2(4000 char),
    submission_workflow_state                       varchar2(4000 char),
    incident_workflow_state                         varchar2(4000 char),
    incident_assigned_user                          varchar2(4000 char),
    submissions_assigned_user                       varchar2(4000 char),
    submission_country_event_occurence              varchar2(4000 char),
    submission_destination_type                     varchar2(4000 char),
    submission_form_type                            varchar2(4000 char),
    submission_receiver                             varchar2(4000 char),
    receiverid                                      varchar2(4000 char),
    submission_actual_submission_date               varchar2(4000 char),
    submission_due_date                             varchar2(4000 char),
    submission_product                              varchar2(4000 char),
    submission_seriousness                          varchar2(4000 char),
    submission_fatal                                varchar2(4000 char),
    submission_life_threatning                      varchar2(4000 char),
    submission_causality                            varchar2(4000 char),
    incident_causality_assessment                   number,
    submission_listedness                           varchar2(4000 char),
    incident_listedness_d                           varchar2(4000 char),
    incident_sender_unique_report_id                varchar2(4000 char),
    incident_sender_wwucid                          varchar2(4000 char),
    submission_authority_confirmation_date          varchar2(4000 char),
    submission_ack_date                             varchar2(4000 char),
    submission_ack_code                             varchar2(4000 char),
    submission_ack_message                          varchar2(4000 char),
    submission_initial_submission_id                number,
    submission_event_llt                            varchar2(4000 char),
    submission_license                              varchar2(4000 char),
    submission_autoscheduling_rule                  varchar2(4000 char),
    submission_license_application_authority_number varchar2(4000 char),
    submission_device_problem_code                  varchar2(4000 char),
    submission_nullification_ammendment             varchar2(4000 char),
    submission_no_submission                        varchar2(4000 char),
    submission_no_submission_reason                 varchar2(4000 char),
    submission_no_submission_reason_other           varchar2(4000 char),
    submission_late_submission                      varchar2(4000 char),
    submission_late_submission_reason               varchar2(4000 char),
    submission_late_submission_reason_other         varchar2(4000 char),
    submission_downgrade                            varchar2(4000 char),
    submission_generate_blinded                     varchar2(4000 char),
    submission_generate_with_privacy                varchar2(4000 char),
    submission_safety_db_submission_id              varchar2(4000 char),
    record_created_date                             timestamp(6),
    record_modified_date                            timestamp(6)
);

alter table halodb.icsr_submission_per_line
    add constraint pk_icsr_sub_per_line
        primary key ( master_id,
                      revision,
                      entity_id )
            using index enable;

