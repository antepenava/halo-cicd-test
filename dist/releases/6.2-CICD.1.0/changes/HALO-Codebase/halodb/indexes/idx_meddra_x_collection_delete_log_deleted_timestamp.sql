-- liquibase formatted sql
-- changeset HALODB:1764329201296 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_delete_log_deleted_timestamp.sql:null:f4604a03e535777864e882420ff39df4f42110ca:create

create index halodb.idx_meddra_x_collection_delete_log_deleted_timestamp on
    halodb.meddra_x_collection_delete_log (
        deleted_timestamp
    );

