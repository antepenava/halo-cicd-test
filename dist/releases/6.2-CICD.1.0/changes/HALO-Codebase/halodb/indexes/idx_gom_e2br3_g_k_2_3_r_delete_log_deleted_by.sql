-- liquibase formatted sql
-- changeset HALODB:1764329124417 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_2_3_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_2_3_r_delete_log_deleted_by.sql:null:14b2b1fd01b4ef8864dcb2306ddb58feec7b09fc:create

create index halodb.idx_gom_e2br3_g_k_2_3_r_delete_log_deleted_by on
    halodb.gom_e2br3_g_k_2_3_r_delete_log (
        deleted_by
    );

