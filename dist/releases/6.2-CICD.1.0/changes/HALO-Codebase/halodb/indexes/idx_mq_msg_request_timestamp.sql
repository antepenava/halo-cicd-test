-- liquibase formatted sql
-- changeset HALODB:1764329248204 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mq_msg_request_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mq_msg_request_timestamp.sql:null:61af4248f25bddf93f3a8f40994f606848f9ffcb:create

create index halodb.idx_mq_msg_request_timestamp on
    halodb.mq_message (
        request_timestamp
    );

