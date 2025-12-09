-- liquibase formatted sql
-- changeset HALODB:1764329117455 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_2_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_2_r_delete_log_deleted_timestamp.sql:null:fce726f746404de6bb916e1ed4dd9b8d7e4d4bd6:create

create index halodb.idx_gom_e2br3_c_2_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_c_2_r_delete_log (
        deleted_timestamp
    );

