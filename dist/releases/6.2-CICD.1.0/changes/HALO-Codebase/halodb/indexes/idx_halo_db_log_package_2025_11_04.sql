-- liquibase formatted sql
-- changeset HALODB:1764329155592 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_04.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_04.sql:null:1ee729ddf40cfd6ec298bcfcc362ac6086e36465:create

create index halodb.idx_halo_db_log_package_2025_11_04 on
    halodb.halo_db_log_tbl_2025_11_04 (
        package_name
    );

