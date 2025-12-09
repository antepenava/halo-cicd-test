-- liquibase formatted sql
-- changeset HALODB:1764329113349 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_mfr_inv_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_mfr_inv_delete_log_deleted_by.sql:null:8735b0b2df90116059f0be17dd02e56a24e11064:create

create index halodb.idx_gom_dev_mfr_inv_delete_log_deleted_by on
    halodb.gom_dev_mfr_inv_delete_log (
        deleted_by
    );

