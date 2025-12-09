-- liquibase formatted sql
-- changeset HALODB:1764329161250 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_10_29.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_10_29.sql:null:9b3c8d33c64df4dcdc163572ed83218ad1829125:create

create index halodb.idx_halo_db_log_text_2025_10_29 on
    halodb.halo_db_log_tbl_2025_10_29 (
        log_text
    );

