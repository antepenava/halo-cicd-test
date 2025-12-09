-- liquibase formatted sql
-- changeset HALODB:1764329159060 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_28.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_28.sql:null:332f87bb810ccd42aebea929fad0b9c00d135db7:create

create index halodb.idx_halo_db_log_procedure_2025_11_28 on
    halodb.halo_db_log_tbl_2025_11_28 (
        procedure_name
    );

