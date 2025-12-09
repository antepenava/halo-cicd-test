-- liquibase formatted sql
-- changeset HALODB:1764329661843 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_halo_entities.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_halo_entities.sql:null:831d418ad4ffd490f87cef1b72f184572641a333:create

create table halodb.gom_halo_entities (
    entity_id            number default halo.gom_halo_entities_seq.nextval not null enable,
    entity_name          varchar2(255 char),
    created_date         timestamp(6) default current_timestamp not null enable,
    nullified_date       timestamp(6),
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    root_orgentity_id    number,
    api_key              varchar2(2000 char),
    gom_halo_entities_id number default ( halo.gom_halo_entities_seq.nextval ) not null enable
);

create unique index halodb.gom_halo_entities_pk on
    halodb.gom_halo_entities (
        entity_id
    );

alter table halodb.gom_halo_entities
    add constraint gom_halo_entities_pk
        primary key ( entity_id )
            using index halodb.gom_halo_entities_pk enable;

