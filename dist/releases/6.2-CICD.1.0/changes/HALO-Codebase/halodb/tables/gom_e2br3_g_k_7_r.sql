-- liquibase formatted sql
-- changeset HALODB:1764329658819 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_g_k_7_r.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_g_k_7_r.sql:null:d6683203cfe8f7a169295dcb7246a753bb9597d3:create

create table halodb.gom_e2br3_g_k_7_r (
    id                   number default halo.gom_e2br3_g_k_7_r_seq.nextval,
    master_id            number,
    revision             number,
    g_k_7_r_1            varchar2(250 char),
    g_k_7_r_2a           varchar2(4 char),
    g_k_7_r_2b           number(8, 0),
    product_id           number,
    seq_num              number,
    g_k_7_r_2b_soc_code  number(22, 0),
    g_k_7_r_2b_hlgt_code number(22, 0),
    g_k_7_r_2b_hlt_code  number(22, 0),
    g_k_7_r_2b_pt_code   number(22, 0),
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    g_k_7_r_1_local      varchar2(1000 char)
);

create unique index halodb.idx_adr_drug_indication_pk on
    halodb.gom_e2br3_g_k_7_r (
        id
    );

alter table halodb.gom_e2br3_g_k_7_r
    add constraint adr_drug_indication_pk
        primary key ( id )
            using index halodb.idx_adr_drug_indication_pk enable;

alter table halodb.gom_e2br3_g_k_7_r
    add constraint cns_gom_e2br3_g_k_7_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_g_k_7_r
    add constraint cns_gom_e2br3_g_k_7_r_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_g_k_7_r
    add constraint gom_e2br3_g_k_7_r_id_nn check ( id is not null ) enable;

