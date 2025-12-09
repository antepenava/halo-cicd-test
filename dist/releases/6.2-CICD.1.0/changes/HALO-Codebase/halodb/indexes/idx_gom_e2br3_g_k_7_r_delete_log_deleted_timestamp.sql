-- liquibase formatted sql
-- changeset HALODB:1764329125462 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_7_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_7_r_delete_log_deleted_timestamp.sql:null:81406565cf96feecd40c31dcb9855faa6f9f650f:create

create index halodb.idx_gom_e2br3_g_k_7_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_g_k_7_r_delete_log (
        deleted_timestamp
    );

