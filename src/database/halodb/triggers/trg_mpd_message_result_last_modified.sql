create or replace editionable trigger halodb.trg_mpd_message_result_last_modified before
    insert or update on halodb.mpd_message_result
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_message_result_last_modified enable;


-- sqlcl_snapshot {"hash":"90460eb4cad5bc9eb4f5aa1e85e9188990f2f3fd","type":"TRIGGER","name":"TRG_MPD_MESSAGE_RESULT_LAST_MODIFIED","schemaName":"HALODB","sxml":""}