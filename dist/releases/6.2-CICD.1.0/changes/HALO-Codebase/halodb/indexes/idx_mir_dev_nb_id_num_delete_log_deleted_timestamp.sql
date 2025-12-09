-- liquibase formatted sql
-- changeset HALODB:1764329205655 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_nb_id_num_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_nb_id_num_delete_log_deleted_timestamp.sql:null:8bc0d8e9042636c5b45604bfd25047cd41d6955c:create

create index halodb.idx_mir_dev_nb_id_num_delete_log_deleted_timestamp on
    halodb.mir_dev_nb_id_num_delete_log (
        deleted_timestamp
    );

