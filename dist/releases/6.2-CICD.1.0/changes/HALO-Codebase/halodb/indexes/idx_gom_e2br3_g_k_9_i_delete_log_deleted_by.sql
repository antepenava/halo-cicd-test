-- liquibase formatted sql
-- changeset HALODB:1764329125791 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_9_i_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_9_i_delete_log_deleted_by.sql:null:a5bd942db1910ed11e0b717176104c06c1e01d84:create

create index halodb.idx_gom_e2br3_g_k_9_i_delete_log_deleted_by on
    halodb.gom_e2br3_g_k_9_i_delete_log (
        deleted_by
    );

