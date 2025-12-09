-- liquibase formatted sql
-- changeset HALODB:1764329142475 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_schedule_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_schedule_entity_id.sql:null:b3248978285866ea8ebef9cc30a131d484bc2327:create

create index halodb.idx_gom_schedule_entity_id on
    halodb.gom_schedule (
        entity_id
    );

