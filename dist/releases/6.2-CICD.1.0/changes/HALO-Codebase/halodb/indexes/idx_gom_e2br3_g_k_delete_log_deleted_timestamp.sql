-- liquibase formatted sql
-- changeset HALODB:1764329126416 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_delete_log_deleted_timestamp.sql:null:9e66398feb64dd682838eea1d3ce799a6cddd7cf:create

create index halodb.idx_gom_e2br3_g_k_delete_log_deleted_timestamp on
    halodb.gom_e2br3_g_k_delete_log (
        deleted_timestamp
    );

