-- liquibase formatted sql
-- changeset HALODB:1764329158301 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_16.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_16.sql:null:aa34821f82bc297854ae08f6a54e424f7775a0c2:create

create index halodb.idx_halo_db_log_procedure_2025_11_16 on
    halodb.halo_db_log_tbl_2025_11_16 (
        procedure_name
    );

