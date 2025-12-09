-- liquibase formatted sql
-- changeset HALODB:1764329152285 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_10.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_10.sql:null:8180dd037815ea5cd6f8df3d509d4296a2ac4af7:create

create index halodb.idx_halo_db_log_level_2025_11_10 on
    halodb.halo_db_log_tbl_2025_11_10 (
        log_level
    );

