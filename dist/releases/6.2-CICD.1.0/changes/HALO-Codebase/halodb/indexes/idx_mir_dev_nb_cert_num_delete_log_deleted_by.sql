-- liquibase formatted sql
-- changeset HALODB:1764329205124 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_nb_cert_num_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_nb_cert_num_delete_log_deleted_by.sql:null:5a5bf3589ca5e53707bb670e2252f6b682b2d118:create

create index halodb.idx_mir_dev_nb_cert_num_delete_log_deleted_by on
    halodb.mir_dev_nb_cert_num_delete_log (
        deleted_by
    );

