-- liquibase formatted sql
-- changeset HALODB:1764329125856 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_9_i_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_9_i_delete_log_deleted_rowid.sql:null:a7079a3c44e11475b55f4fb1734857bc064901ca:create

create index halodb.idx_gom_e2br3_g_k_9_i_delete_log_deleted_rowid on
    halodb.gom_e2br3_g_k_9_i_delete_log (
        deleted_rowid
    );

