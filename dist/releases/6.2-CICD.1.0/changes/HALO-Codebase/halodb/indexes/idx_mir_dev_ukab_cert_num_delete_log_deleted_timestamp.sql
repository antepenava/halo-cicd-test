-- liquibase formatted sql
-- changeset HALODB:1764329206040 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_ukab_cert_num_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_ukab_cert_num_delete_log_deleted_timestamp.sql:null:c67e8ac80439a9ffa12c9090ed900862ea5a6d2f:create

create index halodb.idx_mir_dev_ukab_cert_num_delete_log_deleted_timestamp on
    halodb.mir_dev_ukab_cert_num_delete_log (
        deleted_timestamp
    );

