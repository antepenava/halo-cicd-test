-- liquibase formatted sql
-- changeset HALODB:1764329161584 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_03.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_03.sql:null:c54e0daac7f8d071b816fade2f6d12fdd485d533:create

create index halodb.idx_halo_db_log_text_2025_11_03 on
    halodb.halo_db_log_tbl_2025_11_03 (
        log_text
    );

