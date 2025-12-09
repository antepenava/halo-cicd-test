-- liquibase formatted sql
-- changeset HALODB:1764329205594 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_nb_id_num_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_nb_id_num_delete_log_deleted_rowid.sql:null:3c2251b1f92b305c9f6dbf81c7d2e582f05e22a1:create

create index halodb.idx_mir_dev_nb_id_num_delete_log_deleted_rowid on
    halodb.mir_dev_nb_id_num_delete_log (
        deleted_rowid
    );

