-- liquibase formatted sql
-- changeset HALODB:1764329212241 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_ref_multi_dev_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_ref_multi_dev_delete_log_session_id.sql:null:3c5894c91cb55de5295f2994ac10e9caf64b3899:create

create index halodb.idx_mir_mfr_ref_multi_dev_delete_log_session_id on
    halodb.mir_mfr_ref_multi_dev_delete_log (
        session_id
    );

