-- liquibase formatted sql
-- changeset HALODB:1764329165888 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_12.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_12.sql:null:9fa07d1b65b3f9c25f1bf53c2e3041559b1981d3:create

create index halodb.idx_halo_db_log_user_2025_11_12 on
    halodb.halo_db_log_tbl_2025_11_12 (
        user_name
    );

