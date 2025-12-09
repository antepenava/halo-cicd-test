-- liquibase formatted sql
-- changeset HALODB:1764329214329 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_delete_log_session_id.sql:null:718949a618fa1e33b00e62a1730d944fb7b44b68:create

create index halodb.idx_mir_psr_delete_log_session_id on
    halodb.mir_psr_delete_log (
        session_id
    );

