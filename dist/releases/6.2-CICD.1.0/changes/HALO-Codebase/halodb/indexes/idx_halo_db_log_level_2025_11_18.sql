-- liquibase formatted sql
-- changeset HALODB:1764329152704 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_18.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_18.sql:null:d7de7c0e08d42236e3ca1ddb19ac907f48100477:create

create index halodb.idx_halo_db_log_level_2025_11_18 on
    halodb.halo_db_log_tbl_2025_11_18 (
        log_level
    );

