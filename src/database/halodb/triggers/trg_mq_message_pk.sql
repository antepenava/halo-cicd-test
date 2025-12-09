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


-- sqlcl_snapshot {"hash":"42cfe41436be8b147853ebe57de19d5df795ef90","type":"TRIGGER","name":"TRG_MQ_MESSAGE_PK","schemaName":"HALODB","sxml":""}