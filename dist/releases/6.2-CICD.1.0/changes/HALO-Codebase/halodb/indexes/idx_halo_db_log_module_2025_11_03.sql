-- liquibase formatted sql
-- changeset HALODB:1764329153618 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_03.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_03.sql:null:7397b66a22b16a20e099a3c350698ce7b44edffe:create

create index halodb.idx_halo_db_log_module_2025_11_03 on
    halodb.halo_db_log_tbl_2025_11_03 (
        module_name
    );

