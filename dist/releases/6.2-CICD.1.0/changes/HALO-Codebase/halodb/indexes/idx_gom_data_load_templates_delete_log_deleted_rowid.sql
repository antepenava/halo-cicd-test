-- liquibase formatted sql
-- changeset HALODB:1764329112490 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_data_load_templates_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_data_load_templates_delete_log_deleted_rowid.sql:null:4382a5c37d50f1433c769458e72696a61d6f72c2:create

create index halodb.idx_gom_data_load_templates_delete_log_deleted_rowid on
    halodb.gom_data_load_templates_delete_log (
        deleted_rowid
    );

