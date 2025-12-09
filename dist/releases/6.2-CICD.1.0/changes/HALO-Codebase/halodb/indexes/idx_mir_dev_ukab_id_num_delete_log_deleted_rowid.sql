-- liquibase formatted sql
-- changeset HALODB:1764329206427 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_ukab_id_num_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_ukab_id_num_delete_log_deleted_rowid.sql:null:00ceed39d79973aa42f39e5430c00699b8c69383:create

create index halodb.idx_mir_dev_ukab_id_num_delete_log_deleted_rowid on
    halodb.mir_dev_ukab_id_num_delete_log (
        deleted_rowid
    );

