-- liquibase formatted sql
-- changeset HALODB:1764329164776 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_22.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_22.sql:null:bb3d50ca6b818886bb89e60a6f73c4634608ab54:create

create index halodb.idx_halo_db_log_time_2025_11_22 on
    halodb.halo_db_log_tbl_2025_11_22 (
        log_timestamp
    );

