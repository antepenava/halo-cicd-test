-- liquibase formatted sql
-- changeset HALODB:1764329210053 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_fsca_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_fsca_entity_id.sql:null:88959869dfa67d09adae6a82405aabe4aee48837:create

create index halodb.idx_mir_fsca_entity_id on
    halodb.mir_fsca (
        entity_id
    );

