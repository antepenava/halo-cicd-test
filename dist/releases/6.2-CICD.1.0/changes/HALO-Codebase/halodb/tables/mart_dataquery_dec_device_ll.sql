-- liquibase formatted sql
-- changeset HALODB:1764329686669 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mart_dataquery_dec_device_ll.sql
-- sqlcl_snapshot src/database/halodb/tables/mart_dataquery_dec_device_ll.sql:null:0e1ac483749258ddd89fcb3315bfb0f9354f7307:create

create table halodb.mart_dataquery_dec_device_ll (
    dec_id                        number default halo.mart_dataquery_dec_device_ll_seq.nextval not null enable,
    case_master_id                number,
    case_number                   varchar2(100 byte),
    case_source                   varchar2(4000 byte),
    case_initial_receipt_date     date,
    case_latest_receipt_date      date,
    case_aware_date               date,
    case_report_type              varchar2(254 char),
    case_incident_classification  varchar2(254 char),
    case_date_of_incident_from    date,
    case_date_of_incident_to      date,
    case_reference_number         varchar2(100 byte),
    event_problem_code            varchar2(1000 char),
    event_injury_status           varchar2(50 byte),
    product_id                    number,
    product_as_reported           varchar2(255 byte),
    event_alert_term              varchar2(5 byte),
    event_always_serious_list     varchar2(5 byte),
    product_additional_monitoring varchar2(5 byte),
    run_master_id                 number,
    run_revision                  number,
    source                        varchar2(255 byte),
    create_time                   timestamp(6) default current_timestamp,
    signal_comments               varchar2(4000 byte),
    signal_category               number,
    patient_age                   varchar2(100 byte),
    patient_sex                   varchar2(100 byte),
    patient_age_group             varchar2(100 byte),
    entity_id                     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    data_slice_seq_no             number,
    data_slice_start              date,
    data_slice_end                date,
    annex                         varchar2(2 char),
    event_problem_code_lvl_1      varchar2(1000 char),
    event_problem_code_lvl_2      varchar2(1000 char),
    event_problem_code_lvl_3      varchar2(1000 char),
    case_revision                 number
);

alter table halodb.mart_dataquery_dec_device_ll
    add constraint mart_dataquery_dec_device_ll_pk primary key ( dec_id )
        using index enable;

