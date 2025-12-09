-- liquibase formatted sql
-- changeset HALODB:1764329158009 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_11.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_11.sql:null:77324619227eaf928ad3b8c4dd843f90915dd8b7:create

create index halodb.idx_halo_db_log_procedure_2025_11_11 on
    halodb.halo_db_log_tbl_2025_11_11 (
        procedure_name
    );

