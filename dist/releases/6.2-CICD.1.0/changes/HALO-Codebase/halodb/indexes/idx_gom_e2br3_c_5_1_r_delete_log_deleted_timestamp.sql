-- liquibase formatted sql
-- changeset HALODB:1764329118243 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_5_1_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_5_1_r_delete_log_deleted_timestamp.sql:null:4427dc1abe4d5c096e04daa53995ce074c47b377:create

create index halodb.idx_gom_e2br3_c_5_1_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_c_5_1_r_delete_log (
        deleted_timestamp
    );

