-- liquibase formatted sql
-- changeset HALODB:1764329251879 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_term_level_x_collection_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_term_level_x_collection_delete_log_entity_id.sql:null:fd9c1af19dae7b75f9e31130a58119bee802420f:create

create index halodb.idx_term_level_x_collection_delete_log_entity_id on
    halodb.term_level_x_collection_delete_log (
        entity_id
    );

