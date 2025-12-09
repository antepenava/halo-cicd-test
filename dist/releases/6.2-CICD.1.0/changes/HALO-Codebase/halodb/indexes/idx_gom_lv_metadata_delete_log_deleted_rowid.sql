-- liquibase formatted sql
-- changeset HALODB:1764329131258 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_metadata_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_metadata_delete_log_deleted_rowid.sql:null:9f28bd0e1033336274f0c61c3fcfd063ea92f5a9:create

create index halodb.idx_gom_lv_metadata_delete_log_deleted_rowid on
    halodb.gom_lv_metadata_delete_log (
        deleted_rowid
    );

