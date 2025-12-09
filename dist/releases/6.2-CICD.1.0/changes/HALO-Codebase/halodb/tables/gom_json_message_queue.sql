-- liquibase formatted sql
-- changeset HALODB:1764329662148 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_json_message_queue.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_json_message_queue.sql:null:62b5d6618328fb07a083ef97744e18571a0e9160:create

create table halodb.gom_json_message_queue (
    error_timestamp           timestamp(6),
    json_data                 clob,
    entity_id                 number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    created_timestamp         timestamp(6) default current_timestamp,
    processed_timestamp       timestamp(6),
    session_id                varchar2(30 char),
    gom_json_message_queue_id number default ( halo.seq_gom_json_message_queue_pk.nextval ) not null enable
);

