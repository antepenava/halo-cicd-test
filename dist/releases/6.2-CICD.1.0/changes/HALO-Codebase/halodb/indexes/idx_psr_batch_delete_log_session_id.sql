-- liquibase formatted sql
-- changeset HALODB:1764329249963 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_psr_batch_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_psr_batch_delete_log_session_id.sql:null:2f937349ef26087593e713fccee3fa18a23d0253:create

create index halodb.idx_psr_batch_delete_log_session_id on
    halodb.psr_batch_delete_log (
        session_id
    );

