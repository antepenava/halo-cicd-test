-- liquibase formatted sql
-- changeset HALODB:1764329153092 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_25.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_25.sql:null:ac803d28161dd89d17041c46794890d5c238c944:create

create index halodb.idx_halo_db_log_level_2025_11_25 on
    halodb.halo_db_log_tbl_2025_11_25 (
        log_level
    );

