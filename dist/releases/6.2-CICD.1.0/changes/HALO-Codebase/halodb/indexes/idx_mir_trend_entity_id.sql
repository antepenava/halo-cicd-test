-- liquibase formatted sql
-- changeset HALODB:1764329217374 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_trend_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_trend_entity_id.sql:null:0ac3c50895bb9fefa83ea5dc48e7a625675298f4:create

create index halodb.idx_mir_trend_entity_id on
    halodb.mir_trend (
        entity_id
    );

