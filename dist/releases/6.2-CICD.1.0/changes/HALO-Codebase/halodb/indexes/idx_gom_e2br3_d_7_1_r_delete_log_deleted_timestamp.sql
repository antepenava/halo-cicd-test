-- liquibase formatted sql
-- changeset HALODB:1764329120477 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_7_1_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_7_1_r_delete_log_deleted_timestamp.sql:null:e1f73478bcdd0f40491df127565aa6e76c2b17eb:create

create index halodb.idx_gom_e2br3_d_7_1_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_d_7_1_r_delete_log (
        deleted_timestamp
    );

