create or replace editionable trigger halodb.trg_mpd_device_devid_last_modified before
    insert or update on halodb.mpd_device_devid
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_device_devid_last_modified enable;


-- sqlcl_snapshot {"hash":"5b0345f1bb94f748b41542fb94f0de6236c4e165","type":"TRIGGER","name":"TRG_MPD_DEVICE_DEVID_LAST_MODIFIED","schemaName":"HALODB","sxml":""}