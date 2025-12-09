-- liquibase formatted sql
-- changeset HALODB:1764329154411 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_16.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_16.sql:null:35a85d2dccd0e8edfca888ca86a66e4a00e9467b:create

create index halodb.idx_halo_db_log_module_2025_11_16 on
    halodb.halo_db_log_tbl_2025_11_16 (
        module_name
    );

