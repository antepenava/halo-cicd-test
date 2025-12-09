-- liquibase formatted sql
-- changeset HALODB:1764329155935 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_09.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_09.sql:null:a1529349d8c48abc4a57f60fe5a29ee5e44e1df4:create

create index halodb.idx_halo_db_log_package_2025_11_09 on
    halodb.halo_db_log_tbl_2025_11_09 (
        package_name
    );

