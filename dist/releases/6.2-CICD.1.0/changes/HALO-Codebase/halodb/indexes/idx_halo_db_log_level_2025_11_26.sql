-- liquibase formatted sql
-- changeset HALODB:1764329153146 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_26.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_26.sql:null:bf20cb01d01e5c1248dc341cd353616b022cb48d:create

create index halodb.idx_halo_db_log_level_2025_11_26 on
    halodb.halo_db_log_tbl_2025_11_26 (
        log_level
    );

