-- liquibase formatted sql
-- changeset HALODB:1764329249306 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_psr_approval_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_psr_approval_delete_log_session_id.sql:null:ea0b7d79d75b6e6b17ff7b91cf7e7033e54f20b1:create

create index halodb.idx_psr_approval_delete_log_session_id on
    halodb.psr_approval_delete_log (
        session_id
    );

