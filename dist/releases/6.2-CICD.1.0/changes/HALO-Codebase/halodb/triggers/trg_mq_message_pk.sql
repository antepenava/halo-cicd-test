-- liquibase formatted sql
-- changeset HALODB:1764329877774 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mq_message_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mq_message_pk.sql:null:6954e032262a5ca3491288e8bee373dc5e307e9a:create

create or replace editionable trigger halodb.trg_mq_message_pk before
    insert on halodb.mq_message
    for each row
begin
    if :new.mq_message_id is null then
        :new.mq_message_id := halo.seq_mq_message_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mq_message_pk enable;

