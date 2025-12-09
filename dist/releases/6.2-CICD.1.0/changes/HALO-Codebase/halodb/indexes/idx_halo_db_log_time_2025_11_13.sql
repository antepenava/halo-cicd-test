-- liquibase formatted sql
-- changeset HALODB:1764329164289 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_13.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_13.sql:null:295bf6006603a7258e3d22d07740973096975f64:create

create index halodb.idx_halo_db_log_time_2025_11_13 on
    halodb.halo_db_log_tbl_2025_11_13 (
        log_timestamp
    );

