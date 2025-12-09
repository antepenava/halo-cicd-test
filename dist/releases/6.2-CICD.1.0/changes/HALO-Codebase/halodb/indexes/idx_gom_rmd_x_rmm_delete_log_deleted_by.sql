-- liquibase formatted sql
-- changeset HALODB:1764329140438 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_rmm_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_rmm_delete_log_deleted_by.sql:null:86532aee8e875196cb499a981d5826da6013a177:create

create index halodb.idx_gom_rmd_x_rmm_delete_log_deleted_by on
    halodb.gom_rmd_x_rmm_delete_log (
        deleted_by
    );

