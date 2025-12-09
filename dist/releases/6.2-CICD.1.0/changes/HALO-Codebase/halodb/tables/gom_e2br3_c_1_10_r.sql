-- liquibase formatted sql
-- changeset HALODB:1764329651146 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_c_1_10_r.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_c_1_10_r.sql:null:9901a5574a71b0c83488c153260dbfd495c1a4c9:create

create table halodb.gom_e2br3_c_1_10_r (
    master_id          number,
    c_1_10_r           varchar2(100 char),
    revision           number,
    id                 number default halo.gom_e2br3_c_1_10_r_seq.nextval,
    seq_num            number,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.idx_adr_linked_report_pk on
    halodb.gom_e2br3_c_1_10_r (
        id
    );

alter table halodb.gom_e2br3_c_1_10_r
    add constraint adr_linked_report_pk
        primary key ( id )
            using index halodb.idx_adr_linked_report_pk enable;

alter table halodb.gom_e2br3_c_1_10_r
    add constraint cns_gom_e2br3_c_1_10_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_c_1_10_r
    add constraint cns_gom_e2br3_c_1_10_r_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_c_1_10_r
    add constraint gom_e2br3_c_1_10_r_id_nn check ( id is not null ) enable;

