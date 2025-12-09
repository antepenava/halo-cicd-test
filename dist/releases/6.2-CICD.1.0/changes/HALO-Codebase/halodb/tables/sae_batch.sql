-- liquibase formatted sql
-- changeset HALODB:1764329715895 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\sae_batch.sql
-- sqlcl_snapshot src/database/halodb/tables/sae_batch.sql:null:0ba92a08b7d07c4a31bf6e09b10593d14f929b52:create

create table halodb.sae_batch (
    sae_identifier                       number,
    master_id                            number not null enable,
    revision                             number not null enable,
    gbni_clinical_investigation          number,
    eudamed_id                           varchar2(50 char),
    ci_title                             varchar2(4000 char),
    cip_number                           varchar2(50 char),
    report_type                          number,
    reporting_period_quarter             varchar2(2 char),
    reporting_period_annual              varchar2(50 char),
    mhra_ci_id                           varchar2(50 char),
    org_name                             varchar2(255 char),
    contact_first_name                   varchar2(255 char),
    contact_last_name                    varchar2(255 char),
    contact_email                        varchar2(500 char),
    reference_numbers                    varchar2(4000 char),
    reference_member_states              varchar2(255 char),
    patient_enrolled_to_date             number,
    devices_used_to_date                 number,
    devices_used_to_date_per_country     varchar2(4000 char),
    patient_enrolled_to_date_per_country varchar2(4000 char),
    report_date                          date,
    device_type                          varchar2(255 char),
    model_num                            varchar2(300 char),
    api_response                         clob,
    sae_batch_id                         number default halo.seq_sae_batch_pk.nextval not null enable,
    last_modified_date                   timestamp(6) default current_timestamp not null enable,
    iras_project_id                      varchar2(255 char),
    entity_id                            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_sae_batch on
    halodb.sae_batch (
        sae_batch_id
    );

alter table halodb.sae_batch
    add constraint pk_sae_batch
        primary key ( sae_batch_id )
            using index halodb.pk_sae_batch enable;

