-- liquibase formatted sql
-- changeset HALODB:1764329201107 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_delete_log_deleted_by.sql:null:04e9036449f63c3365405925f561c51bebcc7fb9:create

create index halodb.idx_meddra_x_collection_delete_log_deleted_by on
    halodb.meddra_x_collection_delete_log (
        deleted_by
    );

