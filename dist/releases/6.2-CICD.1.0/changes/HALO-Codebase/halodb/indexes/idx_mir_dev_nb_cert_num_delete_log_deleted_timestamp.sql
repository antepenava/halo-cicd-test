-- liquibase formatted sql
-- changeset HALODB:1764329205258 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_nb_cert_num_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_nb_cert_num_delete_log_deleted_timestamp.sql:null:6e0027c50c233fab16a61682bd5408a1d9e9b55e:create

create index halodb.idx_mir_dev_nb_cert_num_delete_log_deleted_timestamp on
    halodb.mir_dev_nb_cert_num_delete_log (
        deleted_timestamp
    );

