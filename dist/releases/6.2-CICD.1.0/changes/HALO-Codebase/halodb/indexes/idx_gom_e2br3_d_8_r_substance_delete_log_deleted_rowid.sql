-- liquibase formatted sql
-- changeset HALODB:1764329121236 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_8_r_substance_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_8_r_substance_delete_log_deleted_rowid.sql:null:a72c8ecd65f6fd16352d9dada83767f15f957a07:create

create index halodb.idx_gom_e2br3_d_8_r_substance_delete_log_deleted_rowid on
    halodb.gom_e2br3_d_8_r_substance_delete_log (
        deleted_rowid
    );

