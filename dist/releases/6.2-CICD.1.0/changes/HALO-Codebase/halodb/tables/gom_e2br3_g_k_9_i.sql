-- liquibase formatted sql
-- changeset HALODB:1764329659160 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_g_k_9_i.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_g_k_9_i.sql:null:f29ebc032a900dd054a8910bfb5a8bb847ac2e20:create

create table halodb.gom_e2br3_g_k_9_i (
    id                     number default halo.gom_e2br3_g_k_9_i_seq.nextval,
    master_id              number,
    g_k_9_i_1              varchar2(255 char),
    g_k_9_i_3_1a           number,
    g_k_9_i_3_1b           varchar2(255 char),
    g_k_9_i_3_2a           number,
    g_k_9_i_3_2b           varchar2(255 char),
    g_k_9_i_4              varchar2(255 char),
    product_id             number,
    revision               number,
    g_k_9_i_2_r_listedness varchar2(8 char),
    g_k_9_i_2_r_3          varchar2(60 char),
    g_k_9_i_2_r_1          varchar2(60 char),
    g_k_9_i_2_r_2          varchar2(60 char),
    event_id               number,
    ae_dechallenge         varchar2(9 char),
    ae_rechallenge         varchar2(9 char),
    aer_dechallenge        varchar2(9 char),
    aer_rechallenge        varchar2(9 char),
    g_k_9_i_2_r_2_kr_1     number,
    g_k_9_i_2_r_3_kr_1     number,
    g_k_9_i_2_r_3_kr_2     number(1, 0),
    seq_num                number,
    g_k_9_i_2_r_cn_1       number,
    g_k_9_i_2_r_cn_2       number,
    g_k_9_i_cn_1           number,
    g_k_9_i_cn_2           number,
    last_modified_date     timestamp(6) default current_timestamp not null enable,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    dev_event_desc         clob,
    g_k_9_i_2_r_2_local    varchar2(240 char),
    dev_event_desc_local   clob,
    auto_calc_yes_no       number
);

create unique index halodb.idx_adr_drug_event_pk on
    halodb.gom_e2br3_g_k_9_i (
        id
    );

alter table halodb.gom_e2br3_g_k_9_i
    add constraint adr_drug_event_pk
        primary key ( id )
            using index halodb.idx_adr_drug_event_pk enable;

alter table halodb.gom_e2br3_g_k_9_i
    add constraint cns_gom_e2br3_g_k_9_i_drug_id_nn check ( product_id is not null ) enable;

alter table halodb.gom_e2br3_g_k_9_i
    add constraint cns_gom_e2br3_g_k_9_i_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_g_k_9_i
    add constraint cns_gom_e2br3_g_k_9_i_reaction_id_nn check ( event_id is not null ) enable;

alter table halodb.gom_e2br3_g_k_9_i
    add constraint cns_gom_e2br3_g_k_9_i_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_g_k_9_i
    add constraint gom_e2br3_g_k_9_i_id_nn check ( id is not null ) enable;

