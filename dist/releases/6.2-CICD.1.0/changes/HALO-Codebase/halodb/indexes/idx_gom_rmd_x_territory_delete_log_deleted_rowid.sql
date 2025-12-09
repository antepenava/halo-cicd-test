-- liquibase formatted sql
-- changeset HALODB:1764329140962 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_territory_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_territory_delete_log_deleted_rowid.sql:null:aa3f83a17c70a71f5b4990b4d6e839d5f0becbab:create

create index halodb.idx_gom_rmd_x_territory_delete_log_deleted_rowid on
    halodb.gom_rmd_x_territory_delete_log (
        deleted_rowid
    );

