-- liquibase formatted sql
-- changeset HALODB:1764329250961 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_sae_batch_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_sae_batch_delete_log_session_id.sql:null:dad05ec35b10ec15943ce778abc2f9f5b3e238db:create

create index halodb.idx_sae_batch_delete_log_session_id on
    halodb.sae_batch_delete_log (
        session_id
    );

