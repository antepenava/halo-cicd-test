-- liquibase formatted sql
-- changeset HALODB:1764329206511 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_ukab_id_num_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_ukab_id_num_delete_log_deleted_timestamp.sql:null:3f931a90c01456b8660c2b49d03d66377c63c831:create

create index halodb.idx_mir_dev_ukab_id_num_delete_log_deleted_timestamp on
    halodb.mir_dev_ukab_id_num_delete_log (
        deleted_timestamp
    );

