-- liquibase formatted sql
-- changeset HALODB:1764329166459 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_24.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_24.sql:null:eddaab48511caa7a81948932363396d3e7ba007c:create

create index halodb.idx_halo_db_log_user_2025_11_24 on
    halodb.halo_db_log_tbl_2025_11_24 (
        user_name
    );

