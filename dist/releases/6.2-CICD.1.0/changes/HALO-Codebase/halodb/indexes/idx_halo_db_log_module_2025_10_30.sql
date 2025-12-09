-- liquibase formatted sql
-- changeset HALODB:1764329153368 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_10_30.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_10_30.sql:null:52e118cca97108206b20560766aff4af5fc26e53:create

create index halodb.idx_halo_db_log_module_2025_10_30 on
    halodb.halo_db_log_tbl_2025_10_30 (
        module_name
    );

