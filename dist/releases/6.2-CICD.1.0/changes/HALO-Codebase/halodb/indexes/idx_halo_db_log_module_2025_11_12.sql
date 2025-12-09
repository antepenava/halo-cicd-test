-- liquibase formatted sql
-- changeset HALODB:1764329154162 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_12.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_12.sql:null:3b38de476dc7cae7da8427215047b4a418335412:create

create index halodb.idx_halo_db_log_module_2025_11_12 on
    halodb.halo_db_log_tbl_2025_11_12 (
        module_name
    );

