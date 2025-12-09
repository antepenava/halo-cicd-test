-- liquibase formatted sql
-- changeset HALODB:1764329107288 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_activity_reg_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_activity_reg_delete_log_deleted_rowid.sql:null:7a765538eb4497ea48387d5e22ce2597b5426cdd:create

create index halodb.idx_gom_activity_reg_delete_log_deleted_rowid on
    halodb.gom_activity_reg_delete_log (
        deleted_rowid
    );

