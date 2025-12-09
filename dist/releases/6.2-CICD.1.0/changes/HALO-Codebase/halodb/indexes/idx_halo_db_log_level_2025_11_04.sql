-- liquibase formatted sql
-- changeset HALODB:1764329151940 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_04.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_04.sql:null:413245f24e0ce0f86d4e660be52a87fe108edf8e:create

create index halodb.idx_halo_db_log_level_2025_11_04 on
    halodb.halo_db_log_tbl_2025_11_04 (
        log_level
    );

