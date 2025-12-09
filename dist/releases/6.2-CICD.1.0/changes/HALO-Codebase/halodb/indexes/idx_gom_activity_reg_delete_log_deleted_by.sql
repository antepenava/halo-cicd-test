-- liquibase formatted sql
-- changeset HALODB:1764329107230 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_activity_reg_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_activity_reg_delete_log_deleted_by.sql:null:75e07ff549ce616e0cae0470c9303e8a152224b5:create

create index halodb.idx_gom_activity_reg_delete_log_deleted_by on
    halodb.gom_activity_reg_delete_log (
        deleted_by
    );

