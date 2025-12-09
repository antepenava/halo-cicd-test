-- liquibase formatted sql
-- changeset HALODB:1764329152869 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_21.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_21.sql:null:e9a303786a3c47dcd7a30f911cb4238cae8e746f:create

create index halodb.idx_halo_db_log_level_2025_11_21 on
    halodb.halo_db_log_tbl_2025_11_21 (
        log_level
    );

