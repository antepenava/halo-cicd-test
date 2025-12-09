-- liquibase formatted sql
-- changeset HALODB:1764329248345 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mq_msg_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mq_msg_session_id.sql:null:cd6be22611e1d837ea78bf94e44b8b7c6f268294:create

create index halodb.idx_mq_msg_session_id on
    halodb.mq_message (
        session_id
    );

