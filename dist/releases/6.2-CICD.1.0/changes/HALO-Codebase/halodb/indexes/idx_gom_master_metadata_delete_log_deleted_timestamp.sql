-- liquibase formatted sql
-- changeset HALODB:1764329132189 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_master_metadata_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_master_metadata_delete_log_deleted_timestamp.sql:null:c8f24d6eb7c6b72332cc856f135a397127cbf88f:create

create index halodb.idx_gom_master_metadata_delete_log_deleted_timestamp on
    halodb.gom_master_metadata_delete_log (
        deleted_timestamp
    );

