-- liquibase formatted sql
-- changeset HALODB:1764329653449 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_d.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_d.sql:null:784a3583fcaeae4e79f91802b9d50c6ba1b04acb:create

create table halodb.gom_e2br3_d (
    id                                  number default halo.gom_e2br3_d_seq.nextval,
    master_id                           number,
    revision                            number,
    d_2_1                               varchar2(20 char),
    d_2_2a                              number(7, 2),
    d_2_2b                              varchar2(50 char),
    d_2_2_1a                            number(5, 2),
    d_2_2_1b                            varchar2(50 char),
    d_2_3                               number(1, 0),
    d_3                                 number(8, 2),
    d_4                                 number(5, 2),
    d_5                                 varchar2(5 char),
    d_6                                 varchar2(20 char),
    d_7_2                               clob,
    d_7_3                               varchar2(5 char),
    d_9_1                               varchar2(80 char),
    d_9_3                               varchar2(5 char),
    d_1                                 varchar2(60 char),
    d_1_1_1                             varchar2(20 char),
    d_1_1_2                             varchar2(20 char),
    d_1_1_3                             varchar2(20 char),
    d_1_1_4                             varchar2(20 char),
    d_10_1                              varchar2(60 char),
    d_10_2_1                            varchar2(80 char),
    d_10_2_2a                           number(5, 2),
    d_10_2_2b                           varchar2(50 char),
    d_10_3                              varchar2(80 char),
    d_10_4                              number(8, 2),
    d_10_5                              number(5, 2),
    d_10_6                              varchar2(20 char),
    d_10_7_2                            clob,
    resultstestsprocedures              varchar2(2000 char),
    patient_company_code                varchar2(100 char),
    patient_given_name                  varchar2(100 char),
    seq_num                             number,
    patientethnicity                    varchar2(256 char) default 'NI',
    parentagegroup                      number,
    d_cn_1                              varchar2(5 char),
    d_cn_3                              varchar2(120 char),
    d_cn_5                              varchar2(30 char),
    d_cn_6                              clob,
    d_cn_2                              number,
    last_modified_date                  timestamp(6) default current_timestamp not null enable,
    parent_socialsec_number             varchar2(400 char),
    patient_socialsec_number            varchar2(400 char),
    patient_id                          varchar2(200 char),
    randomization_number                varchar2(200 char),
    entity_id                           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    corona_confirmed_flag               number(1, 0),
    d_10_1_local                        varchar2(240 char),
    d_1_local                           varchar2(60 char),
    d_7_2_local                         clob,
    d_7_3_local                         varchar2(5 char),
    imdrf_missing_code_health_effect    varchar2(200 char),
    incision_site                       varchar2(255 char),
    is_pregnant                         number(1, 0),
    num_patients_involved               number(2, 0),
    parent_race                         varchar2(255 char),
    patient_medical_institution_local   varchar2(480 char),
    patient_pregnancy_description_local clob,
    preg_due_date                       date,
    preg_num_of_fetus                   number(2, 0),
    preg_prospective                    number(1, 0),
    is_pregnant_id                      number,
    study_patient_num                   varchar2(60 char),
    dev_number_of_patients              number,
    d_10_7_2_local                      clob,
    neonate_del_date                    date,
    patient_race                        varchar2(256 char) default 'UNK',
    d_5_other                           varchar2(2000 byte),
    d_5_other_local                     varchar2(2000 byte)
);

create unique index halodb.idx_adr_patient_pk on
    halodb.gom_e2br3_d (
        id
    );

alter table halodb.gom_e2br3_d
    add constraint adr_patient_pk
        primary key ( id )
            using index halodb.idx_adr_patient_pk enable;

alter table halodb.gom_e2br3_d
    add constraint cns_gom_e2br3_d_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_d
    add constraint cns_gom_e2br3_d_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_d
    add constraint gom_e2br3_d_id_nn check ( id is not null ) enable;

