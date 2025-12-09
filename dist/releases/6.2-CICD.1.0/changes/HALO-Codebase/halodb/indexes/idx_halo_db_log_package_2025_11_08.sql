-- liquibase formatted sql
-- changeset HALODB:1764329155868 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_08.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_08.sql:null:68e12d75c96c11a313d0091c2a5ea8e3c7f099a7:create

create index halodb.idx_halo_db_log_package_2025_11_08 on
    halodb.halo_db_log_tbl_2025_11_08 (
        package_name
    );

