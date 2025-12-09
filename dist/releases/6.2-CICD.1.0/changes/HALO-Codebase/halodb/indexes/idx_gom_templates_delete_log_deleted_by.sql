-- liquibase formatted sql
-- changeset HALODB:1764329144314 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_templates_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_templates_delete_log_deleted_by.sql:null:b8843fd7227b9b5b2252e925322557c6d0e5aad7:create

create index halodb.idx_gom_templates_delete_log_deleted_by on
    halodb.gom_templates_delete_log (
        deleted_by
    );

