-- liquibase formatted sql
-- changeset HALODB:1764329658112 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_g_k_2_3_r.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_g_k_2_3_r.sql:null:2b1acd1bd433d9e915be22e707bf992a0960c7a7:create

create table halodb.gom_e2br3_g_k_2_3_r (
    master_id                  number,
    id                         number default halo.gom_e2br3_g_k_2_3_r_seq.nextval,
    revision                   number,
    g_k_2_3_r_1                varchar2(250 char),
    g_k_2_3_r_3a               number(12, 2),
    g_k_2_3_r_3b               varchar2(50 char),
    product_id                 number,
    g_k_2_3_r_2a               number,
    g_k_2_3_r_2b               varchar2(50 char),
    g_k_2_3_r_1_kr_1a          varchar2(100 char),
    g_k_2_3_r_1_kr_1b          varchar2(255 char),
    whodrug_id                 varchar2(255 char),
    whodrug_version            varchar2(255 char),
    substance_name_override    varchar2(2000 char),
    subid_target_override      varchar2(2000 char),
    map_icsr_substance_term_id number,
    seq_num                    number,
    migration_substance_term   varchar2(2000 char),
    migration_substance_type   varchar2(1 char),
    migration_substance_code   varchar2(60 char),
    last_modified_date         timestamp(6) default current_timestamp not null enable,
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    g_k_2_3_r_1_local          varchar2(1000 char)
);

create unique index halodb.idx_adr_drug_substance_pk on
    halodb.gom_e2br3_g_k_2_3_r (
        id
    );

alter table halodb.gom_e2br3_g_k_2_3_r
    add constraint adr_drug_substance_pk
        primary key ( id )
            using index halodb.idx_adr_drug_substance_pk enable;

alter table halodb.gom_e2br3_g_k_2_3_r
    add constraint cns_gom_e2br3_g_k_2_3_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_g_k_2_3_r
    add constraint cns_gom_e2br3_g_k_2_3_r_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_g_k_2_3_r
    add constraint gom_e2br3_g_k_2_3_r_id_nn check ( id is not null ) enable;

