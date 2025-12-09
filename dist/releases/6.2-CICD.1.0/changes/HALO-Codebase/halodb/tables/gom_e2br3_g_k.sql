-- liquibase formatted sql
-- changeset HALODB:1764329657589 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_g_k.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_g_k.sql:null:112b99c067d0b78754504682b4e43157d8608034:create

create table halodb.gom_e2br3_g_k (
    id                           number default halo.gom_e2br3_g_k_seq.nextval,
    master_id                    number,
    g_k_1                        number(1, 0),
    g_k_2_2                      varchar2(250 char),
    g_k_2_4                      varchar2(2 char),
    g_k_2_5                      varchar2(5 char),
    g_k_3_1                      varchar2(35 char),
    g_k_3_3                      varchar2(60 char),
    g_k_5a                       number(12, 2),
    g_k_5b                       varchar2(50 char),
    g_k_6a                       number(5, 2),
    g_k_6b                       varchar2(50 char),
    g_k_8                        number,
    revision                     number,
    g_k_3_2                      varchar2(2 char),
    g_k_2_1_1a                   varchar2(1000 char),
    g_k_2_1_2b                   varchar2(1000 char),
    g_k_2_1_2a                   varchar2(1000 char),
    g_k_2_1_1b                   varchar2(1000 char),
    product_type                 number(1, 0),
    unique_safety_db_product_id  varchar2(255 char),
    uuid                         varchar2(36 char),
    whodrug_id                   varchar2(50 char),
    g_k_2_1_kr_1a                varchar2(100 char),
    g_k_2_1_kr_1b                varchar2(255 char),
    whodrug_version              varchar2(255 char),
    acute_flag                   number,
    bioavailability_flag         number,
    black_triangle_flag          number,
    bt_assessor_flag             number(22, 0),
    controlled_release_flag      number,
    drug_name_override           varchar2(2000 char),
    mpid_target_override         varchar2(60 char),
    phpid_target_override        varchar2(60 char),
    map_reported_term_id         number,
    blinded_derived_flag         number,
    seq_num                      number,
    drugsource                   number(1, 0),
    drugsourcetext               varchar2(50 char),
    migration_drug_type          varchar2(1 char),
    formulation_freetext         varchar2(500 char),
    g_k_11                       varchar2(4000 char),
    migration_drug_term          varchar2(2000 char),
    scientific_code              varchar2(2000 char),
    migration_drug_code          varchar2(60 char),
    g_k_cn_1                     varchar2(250 char),
    g_k_cn_2                     varchar2(2000 char),
    g_k_cn_3                     varchar2(5 char),
    g_k_cn_4                     varchar2(250 char),
    sort_order                   number,
    g_k_2_2_cn                   varchar2(250 char),
    last_modified_date           timestamp(6) default current_timestamp not null enable,
    g_k_2_2_eu_1_invented_name   varchar2(4000 char),
    g_k_2_2_eu_2_scientific_name varchar2(4000 char),
    g_k_2_2_eu_3_trademark_name  varchar2(4000 char),
    g_k_2_2_eu_4_strength_name   varchar2(4000 char),
    g_k_2_2_eu_5_form_name       varchar2(4000 char),
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    idf_jp_mpid                  varchar2(100 char),
    drugsourcetext_local         varchar2(200 char),
    g_k_11_local                 varchar2(4000 char),
    g_k_2_2_local                varchar2(1000 char),
    g_k_3_3_local                varchar2(240 char),
    formulation_freetext_local   varchar2(2000 char),
    fda_g_k_1_a                  number(2, 0),
    fda_g_k_10a                  varchar2(50 char) default 'NA',
    who_pharm_form_id            varchar2(10 char),
    mpd_st_pharm_form_id         number
);

create unique index halodb.idx_adr_drug_pk on
    halodb.gom_e2br3_g_k (
        id
    );

alter table halodb.gom_e2br3_g_k
    add constraint adr_drug_pk
        primary key ( id )
            using index halodb.idx_adr_drug_pk enable;

alter table halodb.gom_e2br3_g_k
    add constraint cns_gom_e2br3_g_k_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_g_k
    add constraint cns_gom_e2br3_g_k_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_g_k
    add constraint gom_e2br3_g_k_id_nn check ( id is not null ) enable;

