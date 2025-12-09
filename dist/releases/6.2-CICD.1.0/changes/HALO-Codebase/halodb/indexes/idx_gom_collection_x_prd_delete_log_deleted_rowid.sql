-- liquibase formatted sql
-- changeset HALODB:1764329110985 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_delete_log_deleted_rowid.sql:null:25b84926035750cba780d048c93f40b228bc795f:create

create index halodb.idx_gom_collection_x_prd_delete_log_deleted_rowid on
    halodb.gom_collection_x_prd_delete_log (
        deleted_rowid
    );

