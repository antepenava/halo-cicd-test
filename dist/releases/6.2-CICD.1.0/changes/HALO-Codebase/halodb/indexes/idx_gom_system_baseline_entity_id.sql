-- liquibase formatted sql
-- changeset HALODB:1764329143697 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_system_baseline_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_system_baseline_entity_id.sql:null:1bb8e6d08d500a49fe003bf649d5dd2dea273966:create

create index halodb.idx_gom_system_baseline_entity_id on
    halodb.gom_system_baseline (
        entity_id
    );

