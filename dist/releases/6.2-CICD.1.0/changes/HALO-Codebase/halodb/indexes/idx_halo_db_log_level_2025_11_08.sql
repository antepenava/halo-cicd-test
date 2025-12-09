-- liquibase formatted sql
-- changeset HALODB:1764329152165 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_08.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_08.sql:null:767b929193bad3134208c697d12c25991d83dd8b:create

create index halodb.idx_halo_db_log_level_2025_11_08 on
    halodb.halo_db_log_tbl_2025_11_08 (
        log_level
    );

