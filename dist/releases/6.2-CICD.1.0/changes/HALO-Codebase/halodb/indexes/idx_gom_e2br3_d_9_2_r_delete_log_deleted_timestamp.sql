-- liquibase formatted sql
-- changeset HALODB:1764329121635 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_9_2_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_9_2_r_delete_log_deleted_timestamp.sql:null:7e10edf4cc0ef4530abe5e28901c1281ecc2713f:create

create index halodb.idx_gom_e2br3_d_9_2_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_d_9_2_r_delete_log (
        deleted_timestamp
    );

