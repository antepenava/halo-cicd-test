-- liquibase formatted sql
-- changeset HALODB:1764329140503 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_rmm_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_rmm_delete_log_deleted_rowid.sql:null:cd536b8f6453648250462088ef0608c6beac27a6:create

create index halodb.idx_gom_rmd_x_rmm_delete_log_deleted_rowid on
    halodb.gom_rmd_x_rmm_delete_log (
        deleted_rowid
    );

