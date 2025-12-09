-- liquibase formatted sql
-- changeset HALODB:1764329673415 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_therapy.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_therapy.sql:null:257f89e915df519b3661ea3f5abe2207bfd516ee:create

create table halodb.gom_therapy (
    id                 number default halo.gom_therapy_seq.nextval not null enable,
    master_id          number,
    revision           number,
    compound_code      varchar2(60 char),
    therapy_type       varchar2(12 char),
    therapy_name       varchar2(60 char),
    generic_name       varchar2(4000 char),
    created_date       timestamp(6) default on null current_timestamp not null enable,
    entity_id          number default 1,
    last_modified_date timestamp(6) default on null current_timestamp not null enable
);

alter table halodb.gom_therapy add primary key ( id )
    using index enable;

