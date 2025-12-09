-- liquibase formatted sql
-- changeset HALODB:1764329215906 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_sae_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_sae_entity_id.sql:null:81d9a9c2fb3975f35dd46e2b290bad85c97ac45d:create

create index halodb.idx_mir_sae_entity_id on
    halodb.mir_sae (
        entity_id
    );

