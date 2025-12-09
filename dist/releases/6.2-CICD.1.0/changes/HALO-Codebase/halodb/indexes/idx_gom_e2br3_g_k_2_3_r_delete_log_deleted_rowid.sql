-- liquibase formatted sql
-- changeset HALODB:1764329124488 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_2_3_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_2_3_r_delete_log_deleted_rowid.sql:null:10d683e43210f8c402ecf85d518b1484de64d09b:create

create index halodb.idx_gom_e2br3_g_k_2_3_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_g_k_2_3_r_delete_log (
        deleted_rowid
    );

