-- liquibase formatted sql
-- changeset HALODB:1764329156787 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_23.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_23.sql:null:0fbef09b59d3873566d95f289cb978a79bb904d6:create

create index halodb.idx_halo_db_log_package_2025_11_23 on
    halodb.halo_db_log_tbl_2025_11_23 (
        package_name
    );

