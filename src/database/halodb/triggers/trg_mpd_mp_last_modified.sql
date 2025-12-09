create or replace editionable trigger halodb.trg_mpd_mp_last_modified before
    insert or update on halodb.mpd_mp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_last_modified disable;


-- sqlcl_snapshot {"hash":"bb98ecbeb6b88c47fc3b0bc9a83e373a39a20e68","type":"TRIGGER","name":"TRG_MPD_MP_LAST_MODIFIED","schemaName":"HALODB","sxml":""}