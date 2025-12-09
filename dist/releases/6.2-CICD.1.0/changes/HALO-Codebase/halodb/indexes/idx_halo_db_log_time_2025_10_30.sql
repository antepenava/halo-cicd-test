-- liquibase formatted sql
-- changeset HALODB:1764329163423 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_10_30.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_10_30.sql:null:32e5c1e84c130d119413673deb26d9ab6c89cbc0:create

create index halodb.idx_halo_db_log_time_2025_10_30 on
    halodb.halo_db_log_tbl_2025_10_30 (
        log_timestamp
    );

