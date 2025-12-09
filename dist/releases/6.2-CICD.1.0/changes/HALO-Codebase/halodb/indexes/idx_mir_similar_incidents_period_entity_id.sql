-- liquibase formatted sql
-- changeset HALODB:1764329217007 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_similar_incidents_period_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_similar_incidents_period_entity_id.sql:null:e9aa4a8c141c0e875cedf051a938be2464797945:create

create index halodb.idx_mir_similar_incidents_period_entity_id on
    halodb.mir_similar_incidents_period (
        entity_id
    );

