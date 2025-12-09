-- liquibase formatted sql
-- changeset HALODB:1764329163501 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_10_31.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_10_31.sql:null:53ae27695e9ce76f4f5a63ffaf8f42386650abdb:create

create index halodb.idx_halo_db_log_time_2025_10_31 on
    halodb.halo_db_log_tbl_2025_10_31 (
        log_timestamp
    );

