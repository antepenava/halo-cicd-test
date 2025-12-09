-- liquibase formatted sql
-- changeset HALODB:1764329155115 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_28.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_28.sql:null:c880ba3442d847c4b77b0e0843ff944311c534cb:create

create index halodb.idx_halo_db_log_module_2025_11_28 on
    halodb.halo_db_log_tbl_2025_11_28 (
        module_name
    );

