-- liquibase formatted sql
-- changeset HALODB:1764329164242 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_12.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_12.sql:null:b9676d2af273aee0fcc455b5b2ca11851c6f6d94:create

create index halodb.idx_halo_db_log_time_2025_11_12 on
    halodb.halo_db_log_tbl_2025_11_12 (
        log_timestamp
    );

