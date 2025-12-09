create or replace editionable trigger halodb.trg_mpd_mp_group_last_modified before
    insert or update on halodb.mpd_mp_group
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_group_last_modified disable;


-- sqlcl_snapshot {"hash":"44ceebbd2e3292d2f8fc2671025fb0891c29fb75","type":"TRIGGER","name":"TRG_MPD_MP_GROUP_LAST_MODIFIED","schemaName":"HALODB","sxml":""}