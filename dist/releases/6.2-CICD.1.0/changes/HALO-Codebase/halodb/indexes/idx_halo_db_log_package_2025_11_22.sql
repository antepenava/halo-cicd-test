-- liquibase formatted sql
-- changeset HALODB:1764329156732 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_22.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_22.sql:null:35a649533a234a20ad9007dde182826a3c8fcd55:create

create index halodb.idx_halo_db_log_package_2025_11_22 on
    halodb.halo_db_log_tbl_2025_11_22 (
        package_name
    );

