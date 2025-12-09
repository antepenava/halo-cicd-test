-- liquibase formatted sql
-- changeset HALODB:1764329248280 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mq_msg_sender.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mq_msg_sender.sql:null:24436b4dd5d1633cb2cb393ede9e5135db3475cb:create

create index halodb.idx_mq_msg_sender on
    halodb.mq_message (
        sender
    );

