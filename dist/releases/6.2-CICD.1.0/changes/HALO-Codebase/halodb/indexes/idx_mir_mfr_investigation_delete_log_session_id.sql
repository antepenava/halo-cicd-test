-- liquibase formatted sql
-- changeset HALODB:1764329211592 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_investigation_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_investigation_delete_log_session_id.sql:null:46aaa1381863f965d5d6fddfd519e5108420abab:create

create index halodb.idx_mir_mfr_investigation_delete_log_session_id on
    halodb.mir_mfr_investigation_delete_log (
        session_id
    );

