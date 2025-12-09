-- liquibase formatted sql
-- changeset HALODB:1764329156397 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_16.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_16.sql:null:835ab85d360efd20f7a1cf9c4f3f2be4aecf2c8e:create

create index halodb.idx_halo_db_log_package_2025_11_16 on
    halodb.halo_db_log_tbl_2025_11_16 (
        package_name
    );

