-- liquibase formatted sql
-- changeset HALODB:1764329154288 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_14.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_14.sql:null:58668fa8b7fa235d27f0cee0e6a4e37b6e919bc3:create

create index halodb.idx_halo_db_log_module_2025_11_14 on
    halodb.halo_db_log_tbl_2025_11_14 (
        module_name
    );

