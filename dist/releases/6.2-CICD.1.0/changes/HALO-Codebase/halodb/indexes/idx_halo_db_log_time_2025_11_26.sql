-- liquibase formatted sql
-- changeset HALODB:1764329164984 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_26.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_26.sql:null:06f605bc9e01005839b9e320e7c3cdadc46b8c60:create

create index halodb.idx_halo_db_log_time_2025_11_26 on
    halodb.halo_db_log_tbl_2025_11_26 (
        log_timestamp
    );

