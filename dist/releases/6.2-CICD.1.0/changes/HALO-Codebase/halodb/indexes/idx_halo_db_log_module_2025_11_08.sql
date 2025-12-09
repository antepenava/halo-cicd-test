-- liquibase formatted sql
-- changeset HALODB:1764329153920 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_08.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_08.sql:null:dd6d0fcb3f53cfd3f6901f6303983f3e3a7a8587:create

create index halodb.idx_halo_db_log_module_2025_11_08 on
    halodb.halo_db_log_tbl_2025_11_08 (
        module_name
    );

