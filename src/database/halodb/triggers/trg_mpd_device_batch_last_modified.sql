create or replace editionable trigger halodb.trg_mpd_device_batch_last_modified before
    insert or update on halodb.mpd_device_batch
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_device_batch_last_modified enable;


-- sqlcl_snapshot {"hash":"1ccb40f547804fa4733765208a833b8a15980c3b","type":"TRIGGER","name":"TRG_MPD_DEVICE_BATCH_LAST_MODIFIED","schemaName":"HALODB","sxml":""}