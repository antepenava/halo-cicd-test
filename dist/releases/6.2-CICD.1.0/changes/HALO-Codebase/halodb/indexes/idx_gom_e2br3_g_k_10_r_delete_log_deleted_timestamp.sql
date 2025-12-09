-- liquibase formatted sql
-- changeset HALODB:1764329124087 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_10_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_10_r_delete_log_deleted_timestamp.sql:null:9ebb384c40436e81b02caf19f878d50269a2c8a1:create

create index halodb.idx_gom_e2br3_g_k_10_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_g_k_10_r_delete_log (
        deleted_timestamp
    );

