-- liquibase formatted sql
-- changeset HALODB:1764329153315 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_10_29.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_10_29.sql:null:8ea2065ef13c0a4d7eca6e17a10a745d6a9cda05:create

create index halodb.idx_halo_db_log_module_2025_10_29 on
    halodb.halo_db_log_tbl_2025_10_29 (
        module_name
    );

