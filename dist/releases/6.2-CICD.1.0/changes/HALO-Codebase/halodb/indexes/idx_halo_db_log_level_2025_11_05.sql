-- liquibase formatted sql
-- changeset HALODB:1764329151994 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_05.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_05.sql:null:bb61e86d0816148bfd8d9c83a1b98dd6fd4df5ec:create

create index halodb.idx_halo_db_log_level_2025_11_05 on
    halodb.halo_db_log_tbl_2025_11_05 (
        log_level
    );

