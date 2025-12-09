-- liquibase formatted sql
-- changeset HALODB:1764329252392 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_tmp_hash_inputs_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_tmp_hash_inputs_entity_id.sql:null:4c78596f75d52559f1f56eed75f47ce6f57f5f5a:create

create index halodb.idx_tmp_hash_inputs_entity_id on
    halodb.tmp_hash_inputs (
        entity_id
    );

