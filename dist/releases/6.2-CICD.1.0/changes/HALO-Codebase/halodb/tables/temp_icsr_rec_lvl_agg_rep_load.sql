-- liquibase formatted sql
-- changeset HALODB:1764329718483 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\temp_icsr_rec_lvl_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/tables/temp_icsr_rec_lvl_agg_rep_load.sql:null:861bd9470300b9896afd4cd53b5080292bfb06a5:create

create table halodb.temp_icsr_rec_lvl_agg_rep_load (
    master_id                                               number not null enable,
    revision                                                number not null enable,
    wf_task_instance_completed                              number(1, 0),
    wf_task_instance_taskid                                 number,
    wf_task_instance_completedtime                          timestamp(6),
    wf_task_instance_dueby                                  timestamp(6),
    wf_task_instance_login_user_id                          varchar2(255 char),
    wf_task_name                                            varchar2(255 char),
    wf_name                                                 varchar2(255 char),
    case_intake_id                                          varchar2(4000 char),
    affiliate_incident_creation_date_d                      varchar2(4000 char),
    incident_patient_death_cause_reported_meddra_code_llt   varchar2(4000 char),
    incident_patient_death_cause_determined_meddra_code_llt varchar2(4000 char),
    incident_patient_drug_history_reported_drug             varchar2(4000 char),
    incident_case_identifier_d                              varchar2(4000 char),
    incident_study_reg_number_d                             varchar2(4000 char),
    incident_patient_medical_history_meddra_code            varchar2(4000 char),
    susar_charval1                                          varchar2(10 char),
    incident_causality_assessment                           varchar2(10 char),
    incident_listedness_d                                   varchar2(10 char),
    product_name_coded_conmed                               varchar2(4000 char),
    product_name_coded_interacting                          varchar2(4000 char),
    incident_patient_pregnancy_gestation_period_event_d     varchar2(4000 char),
    incident_linked_report                                  varchar2(4000 char),
    entity_id                                               number
);

alter table halodb.temp_icsr_rec_lvl_agg_rep_load
    add constraint pk_temp_icsr_rec_lvl_agg_rep_load
        primary key ( master_id,
                      revision,
                      entity_id )
            using index enable;

