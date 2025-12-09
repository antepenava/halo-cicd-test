-- liquibase formatted sql
-- changeset HALODB:1764329107346 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_activity_reg_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_activity_reg_delete_log_deleted_timestamp.sql:null:7e9176f227be028fed86253b767ca586994a2b02:create

create index halodb.idx_gom_activity_reg_delete_log_deleted_timestamp on
    halodb.gom_activity_reg_delete_log (
        deleted_timestamp
    );

