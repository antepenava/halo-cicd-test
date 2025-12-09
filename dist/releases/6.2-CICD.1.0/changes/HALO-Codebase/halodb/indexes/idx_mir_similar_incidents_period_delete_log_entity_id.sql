-- liquibase formatted sql
-- changeset HALODB:1764329216874 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_similar_incidents_period_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_similar_incidents_period_delete_log_entity_id.sql:null:554949b88f2a9417c6d8dfa06fdff19d3ea0d484:create

create index halodb.idx_mir_similar_incidents_period_delete_log_entity_id on
    halodb.mir_similar_incidents_period_delete_log (
        entity_id
    );

