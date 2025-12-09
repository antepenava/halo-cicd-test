-- liquibase formatted sql
-- changeset HALODB:1764329152650 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_17.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_17.sql:null:857fa6825b3043612fd8857a015fc453e5c54a5b:create

create index halodb.idx_halo_db_log_level_2025_11_17 on
    halodb.halo_db_log_tbl_2025_11_17 (
        log_level
    );

