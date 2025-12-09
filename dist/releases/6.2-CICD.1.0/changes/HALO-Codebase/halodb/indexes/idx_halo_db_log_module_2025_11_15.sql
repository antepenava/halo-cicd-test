-- liquibase formatted sql
-- changeset HALODB:1764329154346 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_15.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_15.sql:null:aff47432cada035bee04f7a7d7788ed316fde12e:create

create index halodb.idx_halo_db_log_module_2025_11_15 on
    halodb.halo_db_log_tbl_2025_11_15 (
        module_name
    );

