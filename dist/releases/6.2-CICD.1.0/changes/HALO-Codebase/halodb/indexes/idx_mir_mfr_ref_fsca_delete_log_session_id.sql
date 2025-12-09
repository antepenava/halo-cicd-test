-- liquibase formatted sql
-- changeset HALODB:1764329211935 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_ref_fsca_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_ref_fsca_delete_log_session_id.sql:null:9f439fb3e0f642c2090340ec1caf7056b846be01:create

create index halodb.idx_mir_mfr_ref_fsca_delete_log_session_id on
    halodb.mir_mfr_ref_fsca_delete_log (
        session_id
    );

