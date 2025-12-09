-- liquibase formatted sql
-- changeset HALODB:1764329141023 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_territory_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_territory_delete_log_deleted_timestamp.sql:null:74a27d3a3e6a5e74af8a4e0e8bcaad8caab2a057:create

create index halodb.idx_gom_rmd_x_territory_delete_log_deleted_timestamp on
    halodb.gom_rmd_x_territory_delete_log (
        deleted_timestamp
    );

