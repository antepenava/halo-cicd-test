-- liquibase formatted sql
-- changeset HALODB:1764329153797 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_06.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_06.sql:null:bb1f9dbb26ccb3c3bd9ad0b90b62246f37bd17dc:create

create index halodb.idx_halo_db_log_module_2025_11_06 on
    halodb.halo_db_log_tbl_2025_11_06 (
        module_name
    );

