-- liquibase formatted sql
-- changeset HALODB:1764329214760 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_id_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_id_entity_id.sql:null:9b14332abcaaa676fdbbc480d874a811a70ee050:create

create index halodb.idx_mir_psr_id_entity_id on
    halodb.mir_psr_id (
        entity_id
    );

