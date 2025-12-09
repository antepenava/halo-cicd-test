-- liquibase formatted sql
-- changeset HALODB:1764329113412 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_mfr_inv_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_mfr_inv_delete_log_deleted_rowid.sql:null:d2bb7a15138b23691233b2301243dae8e98bbd33:create

create index halodb.idx_gom_dev_mfr_inv_delete_log_deleted_rowid on
    halodb.gom_dev_mfr_inv_delete_log (
        deleted_rowid
    );

