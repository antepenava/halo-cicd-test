-- liquibase formatted sql
-- changeset HALODB:1764329640373 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\dimension_configuration.sql
-- sqlcl_snapshot src/database/halodb/tables/dimension_configuration.sql:null:96cd9934a23a7f07c500a77635269df80dca8ba2:create

create table halodb.dimension_configuration (
    parameter varchar2(4000 char),
    value     varchar2(4000 char),
    entity_id number
);

