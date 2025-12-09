-- liquibase formatted sql
-- changeset HALODB:1764329157163 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_10_29.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_10_29.sql:null:2241f1c8fc3a1585e566014702536945839f5e10:create

create index halodb.idx_halo_db_log_procedure_2025_10_29 on
    halodb.halo_db_log_tbl_2025_10_29 (
        procedure_name
    );

