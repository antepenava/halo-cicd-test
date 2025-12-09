-- liquibase formatted sql
-- changeset HALODB:1764329165036 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_27.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_27.sql:null:ad0b21ae4403e5331a280176f66ba2f179e74bab:create

create index halodb.idx_halo_db_log_time_2025_11_27 on
    halodb.halo_db_log_tbl_2025_11_27 (
        log_timestamp
    );

