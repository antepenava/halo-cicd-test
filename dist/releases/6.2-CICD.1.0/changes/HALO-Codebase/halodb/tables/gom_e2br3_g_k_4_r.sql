-- liquibase formatted sql
-- changeset HALODB:1764329658463 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_g_k_4_r.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_g_k_4_r.sql:null:3c813245a0d6874dc7dc80339103a4bf42ff8a26:create

create table halodb.gom_e2br3_g_k_4_r (
    id                    number default halo.gom_e2br3_g_k_4_r_seq.nextval,
    revision              number,
    g_k_4_r_6a            number(7, 2),
    g_k_4_r_6b            varchar2(50 char),
    g_k_4_r_1a            number,
    g_k_4_r_1b            varchar2(50 char),
    product_id            number,
    master_id             number,
    g_k_4_r_2             number(6, 2),
    g_k_4_r_3             varchar2(50 char),
    g_k_4_r_10_1          varchar2(60 char),
    g_k_4_r_4             varchar2(20 char),
    g_k_4_r_5             varchar2(20 char),
    g_k_4_r_9_1           varchar2(60 char),
    g_k_4_r_8             varchar2(2000 char),
    g_k_4_r_7             varchar2(35 char),
    g_k_4_r_11_1          varchar2(60 char),
    g_k_4_r_10_1_codelist number,
    g_k_4_r_11_1_codelist number,
    seq_num               number,
    g_k_4_r_9_2a          varchar2(60 char),
    g_k_4_r_9_2b          varchar2(60 char),
    g_k_4_r_10_2a         varchar2(60 char),
    g_k_4_r_10_2b         varchar2(60 char),
    g_k_4_r_11_2a         varchar2(60 char),
    g_k_4_r_11_2b         varchar2(60 char),
    g_k_4_r_cn_1          varchar2(50 char),
    g_k_4_r_9_1_codelist  number,
    last_modified_date    timestamp(6) default current_timestamp not null enable,
    g_k_4_r_2_temp        number(4, 2),
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    g_k_4_r_9_1_local     varchar2(4000 char),
    expiration_date       date,
    g_k_4_r_10_1_local    varchar2(240 char),
    g_k_4_r_11_1_local    varchar2(240 char),
    g_k_4_r_7_local       varchar2(140 char),
    g_k_4_r_8_local       varchar2(4000 char),
    daily_dosage          varchar2(200 byte),
    auto_calc_yes_no      number,
    frequency_b_4_k_5_3   varchar2(50 char),
    who_pharm_form_id     varchar2(10 char),
    mpd_st_pharm_form_id  number
);

create unique index halodb.idx_adr_drug_dosage_pk on
    halodb.gom_e2br3_g_k_4_r (
        id
    );

alter table halodb.gom_e2br3_g_k_4_r
    add constraint adr_drug_dosage_pk
        primary key ( id )
            using index halodb.idx_adr_drug_dosage_pk enable;

alter table halodb.gom_e2br3_g_k_4_r
    add constraint cns_gom_e2br3_g_k_4_r_drug_id_nn check ( product_id is not null ) enable;

alter table halodb.gom_e2br3_g_k_4_r
    add constraint cns_gom_e2br3_g_k_4_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_g_k_4_r
    add constraint cns_gom_e2br3_g_k_4_r_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_g_k_4_r
    add constraint gom_e2br3_g_k_4_r_id_nn check ( id is not null ) enable;

