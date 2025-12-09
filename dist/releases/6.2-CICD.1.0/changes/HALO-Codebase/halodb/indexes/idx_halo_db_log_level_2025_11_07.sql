-- liquibase formatted sql
-- changeset HALODB:1764329152104 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_07.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_07.sql:null:f725e8009d31e3473c5d429dd2ed6aaf7a4a9279:create

create index halodb.idx_halo_db_log_level_2025_11_07 on
    halodb.halo_db_log_tbl_2025_11_07 (
        log_level
    );

