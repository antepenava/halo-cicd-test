-- liquibase formatted sql
-- changeset HALODB:1764329212082 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_ref_multi_dev_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_ref_multi_dev_delete_log_deleted_rowid.sql:null:634e5d7b81237b9c1320bdc4b2388bdc359390ce:create

create index halodb.idx_mir_mfr_ref_multi_dev_delete_log_deleted_rowid on
    halodb.mir_mfr_ref_multi_dev_delete_log (
        deleted_rowid
    );

