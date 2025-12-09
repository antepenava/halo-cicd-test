-- liquibase formatted sql
-- changeset HALODB:1764329714254 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mq_message.sql
-- sqlcl_snapshot src/database/halodb/tables/mq_message.sql:null:5065c5b202cb86b69c13c91f8d89c9e63d37c862:create

create table halodb.mq_message (
    mq_message_id     number not null enable,
    master_id         number,
    revision          number,
    mq_code           number,
    content_request   clob,
    content_response  clob,
    request_timestamp timestamp(6),
    sender            varchar2(200 char),
    session_id        varchar2(30 char),
    entity_id         number
);

alter table halodb.mq_message
    add constraint pk_mq_message primary key ( mq_message_id )
        using index enable;

