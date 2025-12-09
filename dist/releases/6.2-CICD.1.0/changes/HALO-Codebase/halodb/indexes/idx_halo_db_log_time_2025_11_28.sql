-- liquibase formatted sql
-- changeset HALODB:1764329165094 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_28.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_28.sql:null:17ce767439e0a5fa31500a7a9bf0b7068f427eed:create

create index halodb.idx_halo_db_log_time_2025_11_28 on
    halodb.halo_db_log_tbl_2025_11_28 (
        log_timestamp
    );

