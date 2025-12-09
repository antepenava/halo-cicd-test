-- liquibase formatted sql
-- changeset HALODB:1764329165201 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_10_30.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_10_30.sql:null:587fdd85707aea1d72adb2c41eaf45dbee018eba:create

create index halodb.idx_halo_db_log_user_2025_10_30 on
    halodb.halo_db_log_tbl_2025_10_30 (
        user_name
    );

