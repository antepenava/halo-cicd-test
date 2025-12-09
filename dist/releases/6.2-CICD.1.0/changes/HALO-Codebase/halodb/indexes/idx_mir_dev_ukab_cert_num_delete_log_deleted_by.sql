-- liquibase formatted sql
-- changeset HALODB:1764329205920 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_ukab_cert_num_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_ukab_cert_num_delete_log_deleted_by.sql:null:bb07f13026fc3320f5b3d7976a1e13be70c29cf9:create

create index halodb.idx_mir_dev_ukab_cert_num_delete_log_deleted_by on
    halodb.mir_dev_ukab_cert_num_delete_log (
        deleted_by
    );

