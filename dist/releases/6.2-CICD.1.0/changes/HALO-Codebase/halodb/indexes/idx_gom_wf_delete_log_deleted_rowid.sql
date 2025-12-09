-- liquibase formatted sql
-- changeset HALODB:1764329147322 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_delete_log_deleted_rowid.sql:null:477fc4ac4143f5a199d232c6e459ca69b46de2df:create

create index halodb.idx_gom_wf_delete_log_deleted_rowid on
    halodb.gom_wf_delete_log (
        deleted_rowid
    );

