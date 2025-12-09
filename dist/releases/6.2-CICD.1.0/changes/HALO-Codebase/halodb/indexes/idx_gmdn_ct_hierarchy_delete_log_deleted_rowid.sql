-- liquibase formatted sql
-- changeset HALODB:1764329105284 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_hierarchy_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_hierarchy_delete_log_deleted_rowid.sql:null:2b921b040a2edc1cb2b9f6cb8bc95826c17ec7f4:create

create index halodb.idx_gmdn_ct_hierarchy_delete_log_deleted_rowid on
    halodb.gmdn_ct_hierarchy_delete_log (
        deleted_rowid
    );

