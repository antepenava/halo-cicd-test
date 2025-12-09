-- liquibase formatted sql
-- changeset HALODB:1764329113662 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_mfr_inv_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_mfr_inv_delete_log_session_id.sql:null:aa6566c2ed29e356841503dc79218dcbda70a4f6:create

create index halodb.idx_gom_dev_mfr_inv_delete_log_session_id on
    halodb.gom_dev_mfr_inv_delete_log (
        session_id
    );

