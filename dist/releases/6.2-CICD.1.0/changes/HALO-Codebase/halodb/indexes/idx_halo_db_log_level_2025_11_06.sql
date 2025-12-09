-- liquibase formatted sql
-- changeset HALODB:1764329152048 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_06.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_06.sql:null:3b8d2b507718faf75841640b5868a4735c8fac12:create

create index halodb.idx_halo_db_log_level_2025_11_06 on
    halodb.halo_db_log_tbl_2025_11_06 (
        log_level
    );

