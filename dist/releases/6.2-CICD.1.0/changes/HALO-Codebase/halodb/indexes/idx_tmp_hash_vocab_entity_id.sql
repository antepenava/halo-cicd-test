-- liquibase formatted sql
-- changeset HALODB:1764329252457 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_tmp_hash_vocab_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_tmp_hash_vocab_entity_id.sql:null:4746de891ec5a941786a672bfe5f777d7e32841f:create

create index halodb.idx_tmp_hash_vocab_entity_id on
    halodb.tmp_hash_vocab (
        entity_id
    );

