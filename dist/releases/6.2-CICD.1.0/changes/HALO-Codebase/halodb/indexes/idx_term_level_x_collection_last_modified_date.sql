-- liquibase formatted sql
-- changeset HALODB:1764329252134 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_term_level_x_collection_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_term_level_x_collection_last_modified_date.sql:null:1f4e1f3d76b3867ec9b2e5984426f996e783b0a8:create

create index halodb.idx_term_level_x_collection_last_modified_date on
    halodb.term_level_x_collection (
        last_modified_date
    );

