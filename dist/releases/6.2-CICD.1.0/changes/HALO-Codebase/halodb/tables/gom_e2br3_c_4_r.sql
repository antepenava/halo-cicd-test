-- liquibase formatted sql
-- changeset HALODB:1764329652462 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_c_4_r.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_c_4_r.sql:null:cb67f4314e10722a79a9c08cf88ae34f6a166602:create

create table halodb.gom_e2br3_c_4_r (
    master_id          number,
    c_4_r_1            varchar2(500 char),
    id                 number default halo.gom_e2br3_c_4_r_seq.nextval,
    revision           number,
    c_4_r_2            blob,
    c_4_r_2_file_name  varchar2(1000 char),
    c_4_r_2_media_type varchar2(500 char),
    seq_num            number,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    attachment_id      number
);

create unique index halodb.idx_adr_literature_ref_pk on
    halodb.gom_e2br3_c_4_r (
        id
    );

alter table halodb.gom_e2br3_c_4_r
    add constraint adr_literature_ref_pk
        primary key ( id )
            using index halodb.idx_adr_literature_ref_pk enable;

alter table halodb.gom_e2br3_c_4_r
    add constraint cns_gom_e2br3_c_4_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_c_4_r
    add constraint cns_gom_e2br3_c_4_r_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_c_4_r
    add constraint gom_e2br3_c_4_r_id_nn check ( id is not null ) enable;

