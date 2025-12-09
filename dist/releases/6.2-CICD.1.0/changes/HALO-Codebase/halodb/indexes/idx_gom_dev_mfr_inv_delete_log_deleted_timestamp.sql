-- liquibase formatted sql
-- changeset HALODB:1764329113471 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_mfr_inv_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_mfr_inv_delete_log_deleted_timestamp.sql:null:41e8f79006bfefc7fba146f801098b3b20ce6760:create

create index halodb.idx_gom_dev_mfr_inv_delete_log_deleted_timestamp on
    halodb.gom_dev_mfr_inv_delete_log (
        deleted_timestamp
    );

