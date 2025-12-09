-- liquibase formatted sql
-- changeset HALODB:1764329139185 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rca_capa_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rca_capa_delete_log_deleted_rowid.sql:null:5cfc04f7a376b4f9888455a04cf6b82395a4f212:create

create index halodb.idx_gom_rca_capa_delete_log_deleted_rowid on
    halodb.gom_rca_capa_delete_log (
        deleted_rowid
    );

