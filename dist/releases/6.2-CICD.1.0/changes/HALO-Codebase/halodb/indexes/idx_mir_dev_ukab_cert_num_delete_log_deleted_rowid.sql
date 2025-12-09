-- liquibase formatted sql
-- changeset HALODB:1764329205981 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_ukab_cert_num_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_ukab_cert_num_delete_log_deleted_rowid.sql:null:debadd898bcf9e529c4f0a77a254f18fd2a8a4db:create

create index halodb.idx_mir_dev_ukab_cert_num_delete_log_deleted_rowid on
    halodb.mir_dev_ukab_cert_num_delete_log (
        deleted_rowid
    );

