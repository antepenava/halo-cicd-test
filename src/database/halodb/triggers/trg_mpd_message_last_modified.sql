create or replace editionable trigger halodb.trg_mpd_message_last_modified before
    insert or update on halodb.mpd_message
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_message_last_modified enable;


-- sqlcl_snapshot {"hash":"a94d273bc97364a0231681ce85fd451f111ddc91","type":"TRIGGER","name":"TRG_MPD_MESSAGE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}