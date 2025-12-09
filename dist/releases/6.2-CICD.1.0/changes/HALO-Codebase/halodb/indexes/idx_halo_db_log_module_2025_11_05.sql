-- liquibase formatted sql
-- changeset HALODB:1764329153736 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_05.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_05.sql:null:4da01f67a18727dfda94490716dcbd160bbf1b44:create

create index halodb.idx_halo_db_log_module_2025_11_05 on
    halodb.halo_db_log_tbl_2025_11_05 (
        module_name
    );

