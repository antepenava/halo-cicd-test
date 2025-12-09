-- liquibase formatted sql
-- changeset HALODB:1764329157090 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_28.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_28.sql:null:552647c3b9ab25026c456a528337592628c9cfcd:create

create index halodb.idx_halo_db_log_package_2025_11_28 on
    halodb.halo_db_log_tbl_2025_11_28 (
        package_name
    );

