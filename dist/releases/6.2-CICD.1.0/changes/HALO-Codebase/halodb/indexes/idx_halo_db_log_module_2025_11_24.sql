-- liquibase formatted sql
-- changeset HALODB:1764329154873 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_24.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_24.sql:null:e8fc804cadae0e743d83f37197342bd2299e822d:create

create index halodb.idx_halo_db_log_module_2025_11_24 on
    halodb.halo_db_log_tbl_2025_11_24 (
        module_name
    );

