-- liquibase formatted sql
-- changeset HALODB:1764329639937 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\crs_gom_therapy.sql
-- sqlcl_snapshot src/database/halodb/tables/crs_gom_therapy.sql:null:bfb2eeb3f39fc4402eb1c840e65b59d77f87d680:create

create table halodb.crs_gom_therapy (
    id                 number not null enable,
    master_id          number,
    revision           number,
    compound_code      varchar2(60 char),
    therapy_type       varchar2(12 char),
    therapy_name       varchar2(60 char),
    generic_name       varchar2(4000 char),
    created_date       timestamp(6) not null enable,
    entity_id          number,
    last_modified_date timestamp(6) not null enable
);

