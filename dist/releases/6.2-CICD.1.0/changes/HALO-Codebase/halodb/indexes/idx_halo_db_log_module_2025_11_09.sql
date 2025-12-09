-- liquibase formatted sql
-- changeset HALODB:1764329153979 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_09.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_09.sql:null:3f8b7a11f29919abd3261e6545a10fce7d9b9f6a:create

create index halodb.idx_halo_db_log_module_2025_11_09 on
    halodb.halo_db_log_tbl_2025_11_09 (
        module_name
    );

