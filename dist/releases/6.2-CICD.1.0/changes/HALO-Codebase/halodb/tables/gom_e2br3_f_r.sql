-- liquibase formatted sql
-- changeset HALODB:1764329657210 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_f_r.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_f_r.sql:null:7e93e1975f42deb934768e29c612b238eb89f28f:create

create table halodb.gom_e2br3_f_r (
    id                 number default halo.gom_e2br3_f_r_seq.nextval,
    master_id          number,
    f_r_1              varchar2(20 char),
    f_r_2_1            varchar2(250 char),
    f_r_2_2a           varchar2(4 char),
    f_r_2_2b           number(8, 0),
    f_r_3_1            number(1, 0),
    f_r_3_2            varchar2(50 char),
    f_r_3_3            varchar2(50 char),
    f_r_4              varchar2(50 char),
    f_r_5              varchar2(50 char),
    f_r_7              varchar2(5 char),
    revision           number,
    f_r_4_unit         varchar2(50 char),
    f_r_5_unit         varchar2(50 char),
    seq_num            number,
    f_r_2_2b_pt_code   number,
    f_r_2_2b_hlt_code  number,
    f_r_2_2b_hlgt_code number,
    f_r_2_2b_soc_code  number,
    f_r_6              varchar2(4000 char),
    f_r_3_4            varchar2(4000 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    f_r_2_1_local      varchar2(1000 char),
    f_r_3_4_local      varchar2(4000 char),
    f_r_6_local        varchar2(4000 char)
);

create unique index halodb.idx_adr_test_pk on
    halodb.gom_e2br3_f_r (
        id
    );

alter table halodb.gom_e2br3_f_r
    add constraint adr_test_pk
        primary key ( id )
            using index halodb.idx_adr_test_pk enable;

alter table halodb.gom_e2br3_f_r
    add constraint cns_gom_e2br3_f_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_f_r
    add constraint cns_gom_e2br3_f_r_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_f_r
    add constraint gom_e2br3_f_r_id_nn check ( id is not null ) enable;

