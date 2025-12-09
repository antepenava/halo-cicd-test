-- liquibase formatted sql
-- changeset HALODB:1764329206356 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_ukab_id_num_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_ukab_id_num_delete_log_deleted_by.sql:null:3ed153a47f0cf81e878cccb85f3b5c762eee4092:create

create index halodb.idx_mir_dev_ukab_id_num_delete_log_deleted_by on
    halodb.mir_dev_ukab_id_num_delete_log (
        deleted_by
    );

