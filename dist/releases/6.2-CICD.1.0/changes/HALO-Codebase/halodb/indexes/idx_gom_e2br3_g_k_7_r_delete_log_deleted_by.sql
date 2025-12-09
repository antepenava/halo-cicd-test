-- liquibase formatted sql
-- changeset HALODB:1764329125327 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_7_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_7_r_delete_log_deleted_by.sql:null:52b1f10f28b1cb35e293a54acad3ebf785c30fd3:create

create index halodb.idx_gom_e2br3_g_k_7_r_delete_log_deleted_by on
    halodb.gom_e2br3_g_k_7_r_delete_log (
        deleted_by
    );

