-- liquibase formatted sql
-- changeset HALODB:1764329158611 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_21.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_21.sql:null:76ca5380a5caa374d54c00826a80857e1cb95163:create

create index halodb.idx_halo_db_log_procedure_2025_11_21 on
    halodb.halo_db_log_tbl_2025_11_21 (
        procedure_name
    );

