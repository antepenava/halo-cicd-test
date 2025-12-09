-- liquibase formatted sql
-- changeset HALODB:1764329214386 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_entity_id.sql:null:db9108443bfd053772451dbe1e84811e237418e1:create

create index halodb.idx_mir_psr_entity_id on
    halodb.mir_psr (
        entity_id
    );

