-- liquibase formatted sql
-- changeset HALODB:1764329251690 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_term_level_x_collection_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_term_level_x_collection_delete_log_deleted_by.sql:null:508ad0d6075c9076a8c2976fad1ce0208ab57e8c:create

create index halodb.idx_term_level_x_collection_delete_log_deleted_by on
    halodb.term_level_x_collection_delete_log (
        deleted_by
    );

