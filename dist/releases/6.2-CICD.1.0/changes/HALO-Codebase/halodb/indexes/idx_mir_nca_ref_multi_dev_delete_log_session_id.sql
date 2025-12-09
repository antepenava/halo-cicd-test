-- liquibase formatted sql
-- changeset HALODB:1764329213004 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_nca_ref_multi_dev_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_nca_ref_multi_dev_delete_log_session_id.sql:null:bfb847184e2c2d43a334577a073567b21c84a1d0:create

create index halodb.idx_mir_nca_ref_multi_dev_delete_log_session_id on
    halodb.mir_nca_ref_multi_dev_delete_log (
        session_id
    );

