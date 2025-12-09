-- liquibase formatted sql
-- changeset HALODB:1764329157667 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_06.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_06.sql:null:2f14f696a9f3ae554456c2fc042b0f654c002bb8:create

create index halodb.idx_halo_db_log_procedure_2025_11_06 on
    halodb.halo_db_log_tbl_2025_11_06 (
        procedure_name
    );

