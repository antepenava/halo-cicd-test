-- liquibase formatted sql
-- changeset HALODB:1764329134658 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentity_x_orgentity_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentity_x_orgentity_delete_log_deleted_rowid.sql:null:b7a6bde96899790059493de152aa6c42a3207b25:create

create index halodb.idx_gom_orgentity_x_orgentity_delete_log_deleted_rowid on
    halodb.gom_orgentity_x_orgentity_delete_log (
        deleted_rowid
    );

