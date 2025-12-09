-- liquibase formatted sql
-- changeset HALODB:1764329652138 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_c_2_r.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_c_2_r.sql:null:542490e0e0e9db4994d264c28cf4527ac3a79c9b:create

create table halodb.gom_e2br3_c_2_r (
    master_id                      number,
    c_2_r_1_1                      varchar2(50 char),
    c_2_r_1_2                      varchar2(60 char),
    c_2_r_1_3                      varchar2(60 char),
    c_2_r_1_4                      varchar2(60 char),
    c_2_r_2_1                      varchar2(60 char),
    c_2_r_2_2                      varchar2(60 char),
    c_2_r_2_3                      varchar2(100 char),
    c_2_r_2_4                      varchar2(35 char),
    c_2_r_2_5                      varchar2(40 char),
    c_2_r_2_6                      varchar2(15 char),
    c_2_r_2_7                      varchar2(33 char),
    c_2_r_3                        varchar2(3 char),
    c_2_r_4                        varchar2(5 char),
    c_2_r_5                        number(1, 0),
    id                             number default halo.gom_e2br3_c_2_r_seq.nextval,
    revision                       number,
    reporteremailaddress           varchar2(255 char),
    c_2_r_4_kr_1                   number(1, 0),
    seq_num                        number,
    othercontact                   number(1, 0),
    speciality                     varchar2(200 char),
    last_modified_date             timestamp(6) default current_timestamp not null enable,
    reporter_fax                   varchar2(50 char),
    organization_number            varchar2(400 char),
    entity_id                      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    is_reporter_contactable_flag   number(1, 0),
    intermediary_type_id           number,
    is_correspondence_contact_flag number(1, 0),
    intermediary_id                number,
    initr_role                     number,
    initr_role_other               varchar2(200 char),
    initr_fac_report_num           varchar2(200 char),
    initr_allow_contact            number(1, 0),
    initr_street_num               varchar2(200 char),
    initr_po_box                   varchar2(50 char),
    initr_alt_fname                varchar2(50 char),
    initr_alt_lname                varchar2(200 char),
    initr_alt_email                varchar2(100 char),
    initr_alt_phone                varchar2(50 char),
    initr_alt_phone_ext            varchar2(50 char),
    initr_inform_mdso              number(1, 0),
    mfr_single_reg_num             varchar2(50 char),
    mfr_address                    varchar2(200 char),
    mfr_building_num               varchar2(200 char),
    mfr_org_entity_id              number,
    ar_single_reg_num              varchar2(50 char),
    ar_building_num                varchar2(200 char),
    ar_address                     varchar2(200 char),
    reporter_id                    varchar2(20 char),
    report_media                   varchar2(30 char),
    mfr_contacted_flag             number(1, 0),
    reporter_institution           varchar2(500 char),
    healthcare_facility_name       varchar2(500 char),
    other_reporter_type_text       varchar2(50 char),
    rept_sent_reg_auth_flag        number(1, 0),
    c_2_r_1_1_local                varchar2(200 char),
    c_2_r_1_2_local                varchar2(240 char),
    c_2_r_1_3_local                varchar2(240 char),
    c_2_r_1_4_local                varchar2(240 char),
    c_2_r_2_1_local                varchar2(240 char),
    c_2_r_2_2_local                varchar2(240 char),
    c_2_r_2_4_local                varchar2(140 char),
    c_2_r_2_6_local                varchar2(60 char),
    c_2_r_2_7_local                varchar2(132 char),
    is_reporter_consent_flag       number(1, 0),
    is_reporter_contact_fu_flag    number(1, 0),
    reporteremailaddress_local     varchar2(1020 char),
    status_reporter                varchar2(500 char),
    submitter_report_role          number
);

create unique index halodb.idx_adr_primary_source_pk on
    halodb.gom_e2br3_c_2_r (
        id
    );

alter table halodb.gom_e2br3_c_2_r
    add constraint adr_primary_source_pk
        primary key ( id )
            using index halodb.idx_adr_primary_source_pk enable;

alter table halodb.gom_e2br3_c_2_r
    add constraint cns_gom_e2br3_c_2_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_c_2_r
    add constraint cns_gom_e2br3_c_2_r_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_c_2_r
    add constraint gom_e2br3_c_2_r_id_nn check ( id is not null ) enable;

