-- liquibase formatted sql
-- changeset HALODB:1764329153202 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_27.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_27.sql:null:625588e6866424b361efb4c1c070dec5895ada41:create

create index halodb.idx_halo_db_log_level_2025_11_27 on
    halodb.halo_db_log_tbl_2025_11_27 (
        log_level
    );

