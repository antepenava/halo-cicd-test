-- liquibase formatted sql
-- changeset HALODB:1764329142538 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_schedule_instances_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_schedule_instances_entity_id.sql:null:60da1e280385f66f10f69be0f54caf8a63864bd9:create

create index halodb.idx_gom_schedule_instances_entity_id on
    halodb.gom_schedule_instances (
        entity_id
    );

