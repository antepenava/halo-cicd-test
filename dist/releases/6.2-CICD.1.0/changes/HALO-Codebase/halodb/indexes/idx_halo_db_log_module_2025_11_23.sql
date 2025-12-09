-- liquibase formatted sql
-- changeset HALODB:1764329154813 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_23.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_23.sql:null:8ae9bb2f86405dda74dcc1a023eb9b0e5c108bd4:create

create index halodb.idx_halo_db_log_module_2025_11_23 on
    halodb.halo_db_log_tbl_2025_11_23 (
        module_name
    );

