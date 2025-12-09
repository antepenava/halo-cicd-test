-- liquibase formatted sql
-- changeset HALODB:1764329154997 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_26.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_26.sql:null:0f5353dfdaa2204bd24be423d03e65d06e67e250:create

create index halodb.idx_halo_db_log_module_2025_11_26 on
    halodb.halo_db_log_tbl_2025_11_26 (
        module_name
    );

