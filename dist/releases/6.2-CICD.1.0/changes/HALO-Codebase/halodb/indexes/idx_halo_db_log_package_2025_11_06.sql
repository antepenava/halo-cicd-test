-- liquibase formatted sql
-- changeset HALODB:1764329155731 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_06.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_06.sql:null:ee19065a6742bfeb73847dda68ebfc897d356ebd:create

create index halodb.idx_halo_db_log_package_2025_11_06 on
    halodb.halo_db_log_tbl_2025_11_06 (
        package_name
    );

