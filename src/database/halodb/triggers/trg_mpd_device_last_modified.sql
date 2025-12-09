create or replace editionable trigger halodb.trg_mpd_device_last_modified before
    insert or update on halodb.mpd_device
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_device_last_modified enable;


-- sqlcl_snapshot {"hash":"f1e2230282600d12a53fd6404b9dd1562234ba25","type":"TRIGGER","name":"TRG_MPD_DEVICE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}