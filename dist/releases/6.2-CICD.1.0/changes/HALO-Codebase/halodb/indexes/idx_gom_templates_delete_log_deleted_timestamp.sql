-- liquibase formatted sql
-- changeset HALODB:1764329144459 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_templates_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_templates_delete_log_deleted_timestamp.sql:null:7be45fe2f44f7bfb71c22d6b9f4b0b2a68724cd8:create

create index halodb.idx_gom_templates_delete_log_deleted_timestamp on
    halodb.gom_templates_delete_log (
        deleted_timestamp
    );

