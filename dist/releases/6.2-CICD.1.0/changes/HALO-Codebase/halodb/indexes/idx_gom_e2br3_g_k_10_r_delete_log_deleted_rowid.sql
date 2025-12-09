-- liquibase formatted sql
-- changeset HALODB:1764329124025 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_10_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_10_r_delete_log_deleted_rowid.sql:null:b59cf401fa4599a8edaf9c1495065a0acf784b46:create

create index halodb.idx_gom_e2br3_g_k_10_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_g_k_10_r_delete_log (
        deleted_rowid
    );

