-- liquibase formatted sql
-- changeset HALODB:1764329152447 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_13.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_13.sql:null:b1d856aa4af2f11d9fd9bcb4f0518d4cfabdc648:create

create index halodb.idx_halo_db_log_level_2025_11_13 on
    halodb.halo_db_log_tbl_2025_11_13 (
        log_level
    );

