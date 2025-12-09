-- liquibase formatted sql
-- changeset HALODB:1764329152600 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_16.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_16.sql:null:65f2f76e3ed5a477c0c4838508e23df8c56a9d5b:create

create index halodb.idx_halo_db_log_level_2025_11_16 on
    halodb.halo_db_log_tbl_2025_11_16 (
        log_level
    );

