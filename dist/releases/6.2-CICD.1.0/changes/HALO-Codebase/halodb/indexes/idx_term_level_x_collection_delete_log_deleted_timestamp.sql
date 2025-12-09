-- liquibase formatted sql
-- changeset HALODB:1764329251818 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_term_level_x_collection_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_term_level_x_collection_delete_log_deleted_timestamp.sql:null:c8843b5022f1ac37bff594455a979b9dc47dda96:create

create index halodb.idx_term_level_x_collection_delete_log_deleted_timestamp on
    halodb.term_level_x_collection_delete_log (
        deleted_timestamp
    );

