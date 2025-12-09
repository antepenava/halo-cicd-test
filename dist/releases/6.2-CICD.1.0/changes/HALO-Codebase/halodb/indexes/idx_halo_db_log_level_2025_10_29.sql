-- liquibase formatted sql
-- changeset HALODB:1764329151591 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_10_29.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_10_29.sql:null:88751d727259da6a4e07ae869b98ce44ef27e541:create

create index halodb.idx_halo_db_log_level_2025_10_29 on
    halodb.halo_db_log_tbl_2025_10_29 (
        log_level
    );

