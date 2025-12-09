-- liquibase formatted sql
-- changeset HALODB:1764329695933 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_clinical_event_info.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_clinical_event_info.sql:null:2dfa476f072d13aa2cf493f16d9d36365075b9cb:create

create table halodb.mir_clinical_event_info (
    mir_clinical_event_info_id  number default halo.seq_mir_clinical_event_info_pk.nextval not null enable,
    event_description_narrative clob,
    imdrf_code_missing          varchar2(300 char),
    num_patients_involved       number(*, 0),
    current_dev_loc             varchar2(254 char),
    current_dev_loc_other_text  varchar2(300 char),
    dev_operator_at_event       varchar2(254 char),
    dev_operator_at_event_other varchar2(50 char),
    dev_usage                   varchar2(254 char),
    dev_usage_other             varchar2(50 char),
    master_id                   number not null enable,
    revision                    number not null enable,
    created_date                timestamp(6) default current_timestamp,
    corona_confirmed_flag       number,
    devices_involved            number,
    mfr_contacted_flag          number,
    covid_test_confirmed_flag   number,
    covid_test_details          varchar2(2000 char),
    injury_status               varchar2(10 char),
    mp_supplier                 varchar2(300 char),
    summary_flag                number,
    summary_count               number,
    last_modified_date          timestamp(6) default current_timestamp not null enable,
    event_procedure_type        varchar2(1000 char),
    patient_remedial_action     clob,
    entity_id                   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_clinical_event_info on
    halodb.mir_clinical_event_info (
        mir_clinical_event_info_id
    );

alter table halodb.mir_clinical_event_info
    add constraint pk_mir_clinical_event_info
        primary key ( mir_clinical_event_info_id )
            using index halodb.pk_mir_clinical_event_info enable;

