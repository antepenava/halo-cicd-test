-- liquibase formatted sql
-- changeset HALODB:1764329113592 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_mfr_inv_delete_log_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_mfr_inv_delete_log_pk.sql:null:2ae625c194c0512b3abb7c5d9ef6f0974e855bab:create

create index halodb.idx_gom_dev_mfr_inv_delete_log_pk on
    halodb.gom_dev_mfr_inv_delete_log (
        gom_dev_mfr_inv_id
    );

