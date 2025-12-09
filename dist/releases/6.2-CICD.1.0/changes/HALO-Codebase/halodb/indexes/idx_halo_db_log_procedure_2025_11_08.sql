-- liquibase formatted sql
-- changeset HALODB:1764329157808 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_08.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_08.sql:null:c7667ed4aae47f1b55f3387104ba6cb1691668d2:create

create index halodb.idx_halo_db_log_procedure_2025_11_08 on
    halodb.halo_db_log_tbl_2025_11_08 (
        procedure_name
    );

