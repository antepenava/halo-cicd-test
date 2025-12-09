-- liquibase formatted sql
-- changeset HALODB:1764329117792 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_4_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_4_r_delete_log_deleted_rowid.sql:null:e6a7e4818b6154637f211f8177393d523707861f:create

create index halodb.idx_gom_e2br3_c_4_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_c_4_r_delete_log (
        deleted_rowid
    );

