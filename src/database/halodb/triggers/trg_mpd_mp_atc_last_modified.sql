create or replace editionable trigger halodb.trg_mpd_mp_atc_last_modified before
    insert or update on halodb.mpd_mp_atc
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_atc_last_modified disable;


-- sqlcl_snapshot {"hash":"e83d4a3380559a384b195d2bb869e7ac76d4e9b2","type":"TRIGGER","name":"TRG_MPD_MP_ATC_LAST_MODIFIED","schemaName":"HALODB","sxml":""}