-- liquibase formatted sql
-- changeset HALODB:1764329152495 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_14.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_14.sql:null:61fe26349174641766cc0b50e11b429bb0eec611:create

create index halodb.idx_halo_db_log_level_2025_11_14 on
    halodb.halo_db_log_tbl_2025_11_14 (
        log_level
    );

