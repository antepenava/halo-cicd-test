-- liquibase formatted sql
-- changeset HALODB:1764329201171 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_delete_log_deleted_by_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_delete_log_deleted_by_u.sql:null:4e5f28739f084f06ee9fe38304fb2315ac3c51a9:create

create index halodb.idx_meddra_x_collection_delete_log_deleted_by_u on
    halodb.meddra_x_collection_delete_log ( upper(deleted_by) );

