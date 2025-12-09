-- liquibase formatted sql
-- changeset HALODB:1764329125400 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_7_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_7_r_delete_log_deleted_rowid.sql:null:1d22b0dfd9ef560c6ac37a2d9a7a2d6384589431:create

create index halodb.idx_gom_e2br3_g_k_7_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_g_k_7_r_delete_log (
        deleted_rowid
    );

