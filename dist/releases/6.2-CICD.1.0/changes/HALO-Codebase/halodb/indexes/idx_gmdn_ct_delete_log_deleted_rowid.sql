-- liquibase formatted sql
-- changeset HALODB:1764329104966 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_delete_log_deleted_rowid.sql:null:78107ca25ed80a6f596312f2486c92e923f20d46:create

create index halodb.idx_gmdn_ct_delete_log_deleted_rowid on
    halodb.gmdn_ct_delete_log (
        deleted_rowid
    );

