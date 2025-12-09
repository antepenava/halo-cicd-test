-- liquibase formatted sql
-- changeset HALODB:1764329155530 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_03.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_03.sql:null:afbf45daa47b4d429b8f1096704603c8f39c4c1c:create

create index halodb.idx_halo_db_log_package_2025_11_03 on
    halodb.halo_db_log_tbl_2025_11_03 (
        package_name
    );

