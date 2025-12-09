-- liquibase formatted sql
-- changeset HALODB:1764329120845 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_8_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_8_r_delete_log_deleted_rowid.sql:null:2b7feb39e215a25fae20d8fead3d9aa1c7ecd1f5:create

create index halodb.idx_gom_e2br3_d_8_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_d_8_r_delete_log (
        deleted_rowid
    );

