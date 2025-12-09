-- liquibase formatted sql
-- changeset HALODB:1764329158977 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_27.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_27.sql:null:8a2bdff2bc99bc0461cdabbd3af6d083b435692a:create

create index halodb.idx_halo_db_log_procedure_2025_11_27 on
    halodb.halo_db_log_tbl_2025_11_27 (
        procedure_name
    );

