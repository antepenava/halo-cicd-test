-- liquibase formatted sql
-- changeset HALODB:1764329139117 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rca_capa_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rca_capa_delete_log_deleted_by.sql:null:ffcceb0112138304d6be534c1e125b26b212526d:create

create index halodb.idx_gom_rca_capa_delete_log_deleted_by on
    halodb.gom_rca_capa_delete_log (
        deleted_by
    );

