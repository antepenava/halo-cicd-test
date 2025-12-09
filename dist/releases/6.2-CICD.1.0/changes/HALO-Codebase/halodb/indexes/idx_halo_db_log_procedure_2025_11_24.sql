-- liquibase formatted sql
-- changeset HALODB:1764329158804 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_24.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_24.sql:null:66d571edc314a01cf1348ba59e8c97b14dd3b3af:create

create index halodb.idx_halo_db_log_procedure_2025_11_24 on
    halodb.halo_db_log_tbl_2025_11_24 (
        procedure_name
    );

