-- liquibase formatted sql
-- changeset HALODB:1764329214264 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_delete_log_entity_id.sql:null:7af0367cee0d60f3ed9a09d4115444061a890eec:create

create index halodb.idx_mir_psr_delete_log_entity_id on
    halodb.mir_psr_delete_log (
        entity_id
    );

