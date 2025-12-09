-- liquibase formatted sql
-- changeset HALODB:1764329153495 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_01.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_01.sql:null:c60dbc2d88909607b53919f65bb4c15f48285197:create

create index halodb.idx_halo_db_log_module_2025_11_01 on
    halodb.halo_db_log_tbl_2025_11_01 (
        module_name
    );

