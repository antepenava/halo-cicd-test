-- liquibase formatted sql
-- changeset HALODB:1764329251752 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_term_level_x_collection_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_term_level_x_collection_delete_log_deleted_rowid.sql:null:aa7250f0c855231390bc2e31fcff8fade78f4d72:create

create index halodb.idx_term_level_x_collection_delete_log_deleted_rowid on
    halodb.term_level_x_collection_delete_log (
        deleted_rowid
    );

