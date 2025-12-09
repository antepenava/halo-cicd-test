-- liquibase formatted sql
-- changeset HALODB:1764329155053 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_27.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_27.sql:null:aaef24ff4de274609391b7e141efe19a4489b175:create

create index halodb.idx_halo_db_log_module_2025_11_27 on
    halodb.halo_db_log_tbl_2025_11_27 (
        module_name
    );

