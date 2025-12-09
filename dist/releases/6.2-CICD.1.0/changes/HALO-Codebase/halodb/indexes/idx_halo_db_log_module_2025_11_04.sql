-- liquibase formatted sql
-- changeset HALODB:1764329153676 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_04.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_04.sql:null:64e84f4636f9075583309594ebf4ec44c4196f81:create

create index halodb.idx_halo_db_log_module_2025_11_04 on
    halodb.halo_db_log_tbl_2025_11_04 (
        module_name
    );

