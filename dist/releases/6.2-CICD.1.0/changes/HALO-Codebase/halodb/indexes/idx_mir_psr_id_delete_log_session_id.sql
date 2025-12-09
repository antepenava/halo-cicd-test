-- liquibase formatted sql
-- changeset HALODB:1764329214695 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_psr_id_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_psr_id_delete_log_session_id.sql:null:ad8c54834584e0a3696b9a66e939cc6d0ae993af:create

create index halodb.idx_mir_psr_id_delete_log_session_id on
    halodb.mir_psr_id_delete_log (
        session_id
    );

