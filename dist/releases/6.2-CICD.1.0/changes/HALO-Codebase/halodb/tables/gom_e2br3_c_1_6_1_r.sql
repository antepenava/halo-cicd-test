-- liquibase formatted sql
-- changeset HALODB:1764329651439 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_c_1_6_1_r.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_c_1_6_1_r.sql:null:fe8f03a12c8e52d21ec846689e0b6645f7d0f231:create

create table halodb.gom_e2br3_c_1_6_1_r (
    master_id              number,
    id                     number default halo.gom_e2br3_c_1_6_1_r_seq.nextval,
    revision               number,
    c_1_6_1_r_1            varchar2(2000 char),
    c_1_6_1_r_2            blob,
    c_1_6_1_r_2_file_name  varchar2(1000 char),
    c_1_6_1_r_2_media_type varchar2(500 char),
    c_1_6_1_r_2_doc_type   number(2, 0),
    seq_num                number,
    last_modified_date     timestamp(6) default current_timestamp not null enable,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.idx_adr_document_pk on
    halodb.gom_e2br3_c_1_6_1_r (
        id
    );

alter table halodb.gom_e2br3_c_1_6_1_r
    add constraint adr_document_pk
        primary key ( id )
            using index halodb.idx_adr_document_pk enable;

alter table halodb.gom_e2br3_c_1_6_1_r
    add constraint cns_gom_e2br3_c_1_6_1_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_c_1_6_1_r
    add constraint cns_gom_e2br3_c_1_6_1_r_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_c_1_6_1_r
    add constraint gom_e2br3_c_1_6_1_r_id_nn check ( id is not null ) enable;

