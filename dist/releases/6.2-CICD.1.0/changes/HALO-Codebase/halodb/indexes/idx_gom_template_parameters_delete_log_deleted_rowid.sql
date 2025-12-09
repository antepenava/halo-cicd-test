-- liquibase formatted sql
-- changeset HALODB:1764329143895 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_template_parameters_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_template_parameters_delete_log_deleted_rowid.sql:null:b085b8633acbd62fd7fb84687117b77d7b6d36b0:create

create index halodb.idx_gom_template_parameters_delete_log_deleted_rowid on
    halodb.gom_template_parameters_delete_log (
        deleted_rowid
    );

