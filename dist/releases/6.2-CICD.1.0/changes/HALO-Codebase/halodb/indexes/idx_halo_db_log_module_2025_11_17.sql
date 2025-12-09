-- liquibase formatted sql
-- changeset HALODB:1764329154471 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_17.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_17.sql:null:2409115e2eacb47168329626b096b658cb1489cd:create

create index halodb.idx_halo_db_log_module_2025_11_17 on
    halodb.halo_db_log_tbl_2025_11_17 (
        module_name
    );

