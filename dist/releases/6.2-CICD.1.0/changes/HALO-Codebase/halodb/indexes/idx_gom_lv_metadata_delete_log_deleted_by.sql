-- liquibase formatted sql
-- changeset HALODB:1764329131199 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_metadata_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_metadata_delete_log_deleted_by.sql:null:7881ced99e80f0dee83cca7ade66f7819d77b8f5:create

create index halodb.idx_gom_lv_metadata_delete_log_deleted_by on
    halodb.gom_lv_metadata_delete_log (
        deleted_by
    );

