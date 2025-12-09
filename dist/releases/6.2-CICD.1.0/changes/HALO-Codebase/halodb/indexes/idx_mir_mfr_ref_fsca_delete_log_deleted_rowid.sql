-- liquibase formatted sql
-- changeset HALODB:1764329211772 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_ref_fsca_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_ref_fsca_delete_log_deleted_rowid.sql:null:50d30ade5088c19edad9e9a612a9850ebc2086df:create

create index halodb.idx_mir_mfr_ref_fsca_delete_log_deleted_rowid on
    halodb.mir_mfr_ref_fsca_delete_log (
        deleted_rowid
    );

