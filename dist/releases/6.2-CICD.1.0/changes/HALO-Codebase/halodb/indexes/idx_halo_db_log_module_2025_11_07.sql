-- liquibase formatted sql
-- changeset HALODB:1764329153863 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_07.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_07.sql:null:c76559c266141ce38c751ce153aad918aaf48fb1:create

create index halodb.idx_halo_db_log_module_2025_11_07 on
    halodb.halo_db_log_tbl_2025_11_07 (
        module_name
    );

