-- liquibase formatted sql
-- changeset HALODB:1764329719600 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\trend_batch.sql
-- sqlcl_snapshot src/database/halodb/tables/trend_batch.sql:null:326b0a79302fa2d3bdf1fcdf4712bf890a5300ed:create

create table halodb.trend_batch (
    trend_batch_id                 number default halo.seq_trend_batch_pk.nextval not null enable,
    master_id                      number not null enable,
    revision                       number not null enable,
    report_date                    date,
    org_name                       varchar2(255 char),
    contact_first_name             varchar2(255 char),
    contact_last_name              varchar2(255 char),
    contact_email                  varchar2(500 char),
    report_type                    number,
    adverse_event_from_date        date,
    adverse_event_to_date          date,
    adverse_event_from_date_format varchar2(50 char),
    adverse_event_to_date_format   varchar2(50 char),
    nca_report_num                 varchar2(100 char),
    mfr_ref_num                    varchar2(300 char),
    nomenclature_code              varchar2(250 char),
    model_num                      varchar2(300 char),
    imdrf_code_choice1             varchar2(100 char),
    imdrf_clinical_code_choice1    varchar2(100 char),
    imdrf_health_code_choice1      varchar2(4000 char),
    last_modified_date             timestamp(6) default current_timestamp not null enable,
    trend_based_upon_code          number,
    trend_based_upon_other         varchar2(1000 char),
    trend_info                     varchar2(1000 char),
    trend_est_trigger_level        varchar2(1000 char),
    trend_identified_date          date,
    entity_id                      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

