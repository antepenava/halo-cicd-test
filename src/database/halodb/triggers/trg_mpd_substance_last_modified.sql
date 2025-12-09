create or replace editionable trigger halodb.trg_mpd_substance_last_modified before
    insert or update on halodb.mpd_substance
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_substance_last_modified disable;


-- sqlcl_snapshot {"hash":"28a9f9cb8c26977af41883ec638a10b5186f1637","type":"TRIGGER","name":"TRG_MPD_SUBSTANCE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}