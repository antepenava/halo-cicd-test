-- liquibase formatted sql
-- changeset HALODB:1764329152225 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_09.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_09.sql:null:ad38a539709bbdd1cc0a1d25707c15030ccad403:create

create index halodb.idx_halo_db_log_level_2025_11_09 on
    halodb.halo_db_log_tbl_2025_11_09 (
        log_level
    );

