-- liquibase formatted sql
-- changeset HALODB:1764329661099 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_event_listedness.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_event_listedness.sql:null:bc49a25c5f42269aad227e81433d462b61806787:create

create table halodb.gom_event_listedness (
    id                 number default halo.gom_event_listedness_seq.nextval not null enable,
    master_id          number,
    revision           number,
    product_id         number,
    event_id           number,
    license_id         number,
    datasheet_name     varchar2(500 char),
    assessment         number,
    last_modified_date timestamp(6),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.gom_event_listedness_pk on
    halodb.gom_event_listedness (
        id
    );

alter table halodb.gom_event_listedness
    add constraint gom_event_listedness_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_event_listedness
    add constraint gom_event_listedness_pk
        primary key ( id )
            using index halodb.gom_event_listedness_pk enable;

alter table halodb.gom_event_listedness
    add constraint gom_event_listedness_revision_nn check ( revision is not null ) enable;

