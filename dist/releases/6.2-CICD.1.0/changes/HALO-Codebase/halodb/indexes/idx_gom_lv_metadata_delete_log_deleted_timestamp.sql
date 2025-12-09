-- liquibase formatted sql
-- changeset HALODB:1764329131322 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_metadata_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_metadata_delete_log_deleted_timestamp.sql:null:5aeae33a2614d6a60ba43fb08473104a312bbf93:create

create index halodb.idx_gom_lv_metadata_delete_log_deleted_timestamp on
    halodb.gom_lv_metadata_delete_log (
        deleted_timestamp
    );

