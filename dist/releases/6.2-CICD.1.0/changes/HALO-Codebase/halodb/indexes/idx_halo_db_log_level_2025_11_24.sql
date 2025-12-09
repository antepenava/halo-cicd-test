-- liquibase formatted sql
-- changeset HALODB:1764329153037 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_24.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_24.sql:null:1338516af01158e8070789750fa8fdf4b9363ec1:create

create index halodb.idx_halo_db_log_level_2025_11_24 on
    halodb.halo_db_log_tbl_2025_11_24 (
        log_level
    );

