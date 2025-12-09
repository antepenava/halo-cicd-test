create or replace editionable trigger halodb.trg_mpd_substance_name_last_modified before
    insert or update on halodb.mpd_substance_name
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_substance_name_last_modified disable;


-- sqlcl_snapshot {"hash":"1d8db29f0b85f82291ef19cf3dcad8abe5ebcd75","type":"TRIGGER","name":"TRG_MPD_SUBSTANCE_NAME_LAST_MODIFIED","schemaName":"HALODB","sxml":""}