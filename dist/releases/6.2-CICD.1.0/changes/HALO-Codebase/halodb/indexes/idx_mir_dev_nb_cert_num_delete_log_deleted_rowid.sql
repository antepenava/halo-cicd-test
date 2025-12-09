-- liquibase formatted sql
-- changeset HALODB:1764329205188 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_nb_cert_num_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_nb_cert_num_delete_log_deleted_rowid.sql:null:8b7c1cf6bfd9eea9a9c1b32fdff440cd7b592983:create

create index halodb.idx_mir_dev_nb_cert_num_delete_log_deleted_rowid on
    halodb.mir_dev_nb_cert_num_delete_log (
        deleted_rowid
    );

