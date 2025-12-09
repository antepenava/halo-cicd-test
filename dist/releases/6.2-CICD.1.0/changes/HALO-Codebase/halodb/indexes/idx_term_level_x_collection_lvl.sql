-- liquibase formatted sql
-- changeset HALODB:1764329252206 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_term_level_x_collection_lvl.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_term_level_x_collection_lvl.sql:null:1ccb7f656e743740ff67e7ce48ed183520ec9401:create

create index halodb.idx_term_level_x_collection_lvl on
    halodb.term_level_x_collection (
        collection_id,
        collection_revision,
        term_level,
        code
    );

