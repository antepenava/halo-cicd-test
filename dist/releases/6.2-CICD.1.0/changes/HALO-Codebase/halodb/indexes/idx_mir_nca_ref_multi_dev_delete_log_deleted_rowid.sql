-- liquibase formatted sql
-- changeset HALODB:1764329212853 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_nca_ref_multi_dev_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_nca_ref_multi_dev_delete_log_deleted_rowid.sql:null:5bb9054a0058e25faa1db794d54617adad7d18c2:create

create index halodb.idx_mir_nca_ref_multi_dev_delete_log_deleted_rowid on
    halodb.mir_nca_ref_multi_dev_delete_log (
        deleted_rowid
    );

