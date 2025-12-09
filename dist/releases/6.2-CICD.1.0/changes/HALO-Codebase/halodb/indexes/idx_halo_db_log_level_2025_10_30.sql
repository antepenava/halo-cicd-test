-- liquibase formatted sql
-- changeset HALODB:1764329151648 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_10_30.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_10_30.sql:null:ebb49dac677a5abf1c7e267d2cad8afe1d7b97af:create

create index halodb.idx_halo_db_log_level_2025_10_30 on
    halodb.halo_db_log_tbl_2025_10_30 (
        log_level
    );

