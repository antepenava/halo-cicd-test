-- liquibase formatted sql
-- changeset HALODB:1764329651719 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_c_1_9_1_r.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_c_1_9_1_r.sql:null:dc064c121850e5c3789b83c54603739c4c6e4b46:create

create table halodb.gom_e2br3_c_1_9_1_r (
    master_id          number,
    c_1_9_1_r_1        varchar2(100 char),
    c_1_9_1_r_2        varchar2(100 char),
    id                 number default halo.gom_e2br3_c_1_9_1_r_seq.nextval,
    revision           number,
    seq_num            number,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.idx_adr_other_case_identifier_pk on
    halodb.gom_e2br3_c_1_9_1_r (
        id
    );

alter table halodb.gom_e2br3_c_1_9_1_r
    add constraint adr_other_case_identifier_pk
        primary key ( id )
            using index halodb.idx_adr_other_case_identifier_pk enable;

alter table halodb.gom_e2br3_c_1_9_1_r
    add constraint cns_gom_e2br3_c_1_9_1_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_c_1_9_1_r
    add constraint cns_gom_e2br3_c_1_9_1_r_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_c_1_9_1_r
    add constraint gom_e2br3_c_1_9_1_r_id_nn check ( id is not null ) enable;

