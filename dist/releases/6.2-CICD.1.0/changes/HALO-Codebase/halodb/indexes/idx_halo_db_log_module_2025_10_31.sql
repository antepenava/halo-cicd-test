-- liquibase formatted sql
-- changeset HALODB:1764329153427 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_10_31.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_10_31.sql:null:062a325d06f8a9031a3a6a4ece8ac1793165b0db:create

create index halodb.idx_halo_db_log_module_2025_10_31 on
    halodb.halo_db_log_tbl_2025_10_31 (
        module_name
    );

