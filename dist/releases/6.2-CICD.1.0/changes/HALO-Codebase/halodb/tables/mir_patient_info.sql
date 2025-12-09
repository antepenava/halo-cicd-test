-- liquibase formatted sql
-- changeset HALODB:1764329701734 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_patient_info.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_patient_info.sql:null:a20a17521be0ce35973153a07cf467abcf13bca3:create

create table halodb.mir_patient_info (
    mir_patient_info_id                number default halo.seq_mir_patient_info_pk.nextval not null enable,
    imdrf_missing_code_health_effect   varchar2(200 char),
    age_years                          number(*, 0),
    age_months                         number(*, 0),
    age_days                           number(*, 0),
    gender                             varchar2(30 char),
    mass_kg                            number,
    patient_prior_medication_narrative clob,
    master_id                          number not null enable,
    revision                           number not null enable,
    created_date                       timestamp(6) default current_timestamp,
    implant_leftright                  varchar2(20 char),
    muscle_placement                   varchar2(255 char),
    incision_site                      varchar2(255 char),
    last_modified_date                 timestamp(6) default current_timestamp not null enable,
    breast_capsulectomy_flag           number,
    entity_id                          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_patient_info on
    halodb.mir_patient_info (
        mir_patient_info_id
    );

alter table halodb.mir_patient_info
    add constraint pk_mir_patient_info
        primary key ( mir_patient_info_id )
            using index halodb.pk_mir_patient_info enable;

