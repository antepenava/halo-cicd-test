-- liquibase formatted sql
-- changeset HALODB:1764329114996 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2bfda_b_4_k_20_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2bfda_b_4_k_20_delete_log_deleted_rowid.sql:null:44c2927acc4843b06b912bcca40ccd839a3a75f3:create

create index halodb.idx_gom_e2bfda_b_4_k_20_delete_log_deleted_rowid on
    halodb.gom_e2bfda_b_4_k_20_delete_log (
        deleted_rowid
    );

