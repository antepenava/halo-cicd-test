create or replace editionable trigger halodb.trg_mpd_mp_mpid_last_modified before
    insert or update on halodb.mpd_mp_mpid
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_mpid_last_modified disable;


-- sqlcl_snapshot {"hash":"1c36b0e05f5eef7545c3d3e605beebc9799310df","type":"TRIGGER","name":"TRG_MPD_MP_MPID_LAST_MODIFIED","schemaName":"HALODB","sxml":""}