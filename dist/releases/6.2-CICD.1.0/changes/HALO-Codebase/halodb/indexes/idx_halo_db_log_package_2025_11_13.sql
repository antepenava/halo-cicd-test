-- liquibase formatted sql
-- changeset HALODB:1764329156197 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_13.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_13.sql:null:df42f145c00e7228a076165807bf0cead0c826dd:create

create index halodb.idx_halo_db_log_package_2025_11_13 on
    halodb.halo_db_log_tbl_2025_11_13 (
        package_name
    );

