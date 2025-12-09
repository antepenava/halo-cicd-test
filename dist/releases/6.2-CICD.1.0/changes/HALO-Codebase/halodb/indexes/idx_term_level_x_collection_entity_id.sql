-- liquibase formatted sql
-- changeset HALODB:1764329252008 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_term_level_x_collection_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_term_level_x_collection_entity_id.sql:null:602162fe27834b44d5d667f3e5e806f0a18f97b1:create

create index halodb.idx_term_level_x_collection_entity_id on
    halodb.term_level_x_collection (
        entity_id
    );

