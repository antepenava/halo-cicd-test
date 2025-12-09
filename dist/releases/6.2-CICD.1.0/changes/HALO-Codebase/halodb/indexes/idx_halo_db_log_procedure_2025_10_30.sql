-- liquibase formatted sql
-- changeset HALODB:1764329157230 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_10_30.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_10_30.sql:null:b6c8ca31673634c5718ea26566b429e7e2094385:create

create index halodb.idx_halo_db_log_procedure_2025_10_30 on
    halodb.halo_db_log_tbl_2025_10_30 (
        procedure_name
    );

