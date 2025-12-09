-- liquibase formatted sql
-- changeset HALODB:1764329152813 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_20.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_20.sql:null:6fb678a9b9d8f98f192281d15af6d2de3d864f9d:create

create index halodb.idx_halo_db_log_level_2025_11_20 on
    halodb.halo_db_log_tbl_2025_11_20 (
        log_level
    );

