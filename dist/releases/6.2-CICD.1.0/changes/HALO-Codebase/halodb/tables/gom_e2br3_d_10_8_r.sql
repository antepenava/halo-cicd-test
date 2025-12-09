-- liquibase formatted sql
-- changeset HALODB:1764329654043 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_d_10_8_r.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_d_10_8_r.sql:null:7a99b7d3b001312e7a67c4e2e443f0e04652caf5:create

create table halodb.gom_e2br3_d_10_8_r (
    master_id                       number,
    revision                        number,
    id                              number default halo.gom_e2br3_d_10_8_r_seq.nextval,
    d_10_8_r_1                      varchar2(250 char),
    d_10_8_r_2a                     varchar2(1000 char),
    d_10_8_r_2b                     varchar2(1000 char),
    d_10_8_r_3a                     varchar2(1000 char),
    d_10_8_r_3b                     varchar2(250 char),
    d_10_8_r_4                      varchar2(20 char),
    d_10_8_r_5                      varchar2(20 char),
    d_10_8_r_6a                     varchar2(4 char),
    d_10_8_r_6b                     number(8, 0),
    d_10_8_r_7a                     varchar2(4 char),
    d_10_8_r_7b                     number(8, 0),
    d_10_8_r_1_kr_1a                varchar2(100 char),
    d_10_8_r_1_kr_1b                varchar2(255 char),
    whodrug_id                      varchar2(255 char),
    whodrug_version                 varchar2(255 char),
    seq_num                         number,
    d_10_8_r_6b_pt_code             number,
    d_10_8_r_7b_pt_code             number,
    d_10_8_r_6b_hlt_code            number,
    d_10_8_r_7b_hlt_code            number,
    d_10_8_r_6b_hlgt_code           number,
    d_10_8_r_7b_hlgt_code           number,
    d_10_8_r_6b_soc_code            number,
    d_10_8_r_7b_soc_code            number,
    map_reported_term_id            number,
    blinded_derived_flag            number,
    drug_name_override              varchar2(4000 char),
    mpid_target_override            varchar2(60 char),
    phpid_target_override           varchar2(60 char),
    migration_drug_type             varchar2(1 char),
    black_triangle_flag             number,
    atc_code                        varchar2(10 char),
    formulation_freetext            varchar2(500 char),
    migration_drug_term             varchar2(2000 char),
    migration_drug_code             varchar2(60 char),
    last_modified_date              timestamp(6) default current_timestamp not null enable,
    d_10_8_r_1_eu_1_invented_name   varchar2(4000 char),
    d_10_8_r_1_eu_2_scientific_name varchar2(4000 char),
    d_10_8_r_1_eu_3_trademark_name  varchar2(4000 char),
    d_10_8_r_1_eu_4_strength_name   varchar2(4000 char),
    d_10_8_r_1_eu_5_form_name       varchar2(4000 char),
    entity_id                       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    formulation_freetext_local      varchar2(2000 char),
    scientific_code                 varchar2(2000 char),
    idf_jp_mpid                     varchar2(100 char),
    d_10_8_r_1_eu_6_container_name  varchar2(500 char),
    d_10_8_r_1_eu_8_intended_use    varchar2(500 char),
    d_10_8_r_1_local                varchar2(1000 char),
    mpd_st_pharm_form_id            number,
    who_pharm_form_id               varchar2(10 char)
);

create unique index halodb.idx_adr_parent_past_drug_pk on
    halodb.gom_e2br3_d_10_8_r (
        id
    );

alter table halodb.gom_e2br3_d_10_8_r
    add constraint adr_parent_past_drug_pk
        primary key ( id )
            using index halodb.idx_adr_parent_past_drug_pk enable;

alter table halodb.gom_e2br3_d_10_8_r
    add constraint cns_gom_e2br3_d_10_8_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_d_10_8_r
    add constraint cns_gom_e2br3_d_10_8_r_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_d_10_8_r
    add constraint gom_e2br3_d_10_8_r_id_nn check ( id is not null ) enable;

