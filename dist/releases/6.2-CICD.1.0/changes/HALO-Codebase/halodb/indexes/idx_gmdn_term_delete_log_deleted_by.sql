-- liquibase formatted sql
-- changeset HALODB:1764329106163 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_term_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_term_delete_log_deleted_by.sql:null:4b91449eb42e9cc6c86d6975ef3ccb477e92646b:create

create index halodb.idx_gmdn_term_delete_log_deleted_by on
    halodb.gmdn_term_delete_log (
        deleted_by
    );

