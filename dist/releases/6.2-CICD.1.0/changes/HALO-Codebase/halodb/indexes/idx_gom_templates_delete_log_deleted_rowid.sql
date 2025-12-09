-- liquibase formatted sql
-- changeset HALODB:1764329144387 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_templates_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_templates_delete_log_deleted_rowid.sql:null:fd10f082a37e91de8571da6dcf8fd2e4e4f469e8:create

create index halodb.idx_gom_templates_delete_log_deleted_rowid on
    halodb.gom_templates_delete_log (
        deleted_rowid
    );

