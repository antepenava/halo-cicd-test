-- liquibase formatted sql
-- changeset HALODB:1764329659980 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_h.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_h.sql:null:5eabb2e252d38141ccde39eee3881a6e57c99d57:create

create table halodb.gom_e2br3_h (
    id                  number default halo.gom_e2br3_h_seq.nextval,
    master_id           number,
    h_1                 clob,
    h_2                 clob,
    h_4                 clob,
    revision            number,
    case_ser_calculated varchar2(10 char),
    h_1_comprehend      clob,
    seq_num             number,
    last_modified_date  timestamp(6) default current_timestamp not null enable,
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    additional_notes    clob
);

create unique index halodb.idx_adr_summary_pk on
    halodb.gom_e2br3_h (
        id
    );

alter table halodb.gom_e2br3_h
    add constraint adr_summary_pk
        primary key ( id )
            using index halodb.idx_adr_summary_pk enable;

alter table halodb.gom_e2br3_h
    add constraint cns_gom_e2br3_h_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_h
    add constraint cns_gom_e2br3_h_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_h
    add constraint gom_e2br3_h_id_nn check ( id is not null ) enable;

