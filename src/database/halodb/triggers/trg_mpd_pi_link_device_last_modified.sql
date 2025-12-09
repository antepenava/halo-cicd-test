create or replace editionable trigger halodb.trg_mpd_pi_link_device_last_modified before
    insert or update on halodb.mpd_pi_link_device
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_pi_link_device_last_modified enable;


-- sqlcl_snapshot {"hash":"8ae5de7db85e3e8b81c81dde6a6371c8423e152e","type":"TRIGGER","name":"TRG_MPD_PI_LINK_DEVICE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}