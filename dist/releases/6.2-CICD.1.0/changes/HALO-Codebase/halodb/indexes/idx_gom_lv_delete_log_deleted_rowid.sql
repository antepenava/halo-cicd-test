-- liquibase formatted sql
-- changeset HALODB:1764329130580 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_delete_log_deleted_rowid.sql:null:296cbc7961002fbf11f3cdf3640df2d6bfb26fc0:create

create index halodb.idx_gom_lv_delete_log_deleted_rowid on
    halodb.gom_lv_delete_log (
        deleted_rowid
    );

