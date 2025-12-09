-- liquibase formatted sql
-- changeset HALODB:1764329644329 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_blobs.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_blobs.sql:null:ac2d92522e4247481de1badfa9e4b674fc682374:create

create table halodb.gom_blobs (
    id             number default halo.gom_blobs_seq.nextval,
    attachment     blob,
    filename       varchar2(255 char),
    report_id      number,
    base64         clob,
    processed      number,
    processed_date timestamp(6),
    entity_id      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_blobs_pk on
    halodb.gom_blobs (
        id
    );

alter table halodb.gom_blobs
    add constraint gom_blobs_id_nn check ( id is not null ) enable;

alter table halodb.gom_blobs
    add constraint gom_blobs_pk
        primary key ( id )
            using index halodb.gom_blobs_pk enable;

