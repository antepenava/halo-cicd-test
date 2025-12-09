-- liquibase formatted sql
-- changeset HALODB:1764329640564 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\dimension_refresh.sql
-- sqlcl_snapshot src/database/halodb/tables/dimension_refresh.sql:null:fa00ab9bfa4876743bdc96b26512588054d2ff80:create

create table halodb.dimension_refresh (
    master_id          number,
    revision           number,
    entity_id          number,
    master_coreprocess number
);

