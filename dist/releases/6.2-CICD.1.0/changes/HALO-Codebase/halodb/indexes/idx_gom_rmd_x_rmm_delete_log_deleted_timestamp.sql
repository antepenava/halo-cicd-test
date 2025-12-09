-- liquibase formatted sql
-- changeset HALODB:1764329140576 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_rmm_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_rmm_delete_log_deleted_timestamp.sql:null:215262665804223d6c64eadad2dc59abdeb7da2c:create

create index halodb.idx_gom_rmd_x_rmm_delete_log_deleted_timestamp on
    halodb.gom_rmd_x_rmm_delete_log (
        deleted_timestamp
    );

