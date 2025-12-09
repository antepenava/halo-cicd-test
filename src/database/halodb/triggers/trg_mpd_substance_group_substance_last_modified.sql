create or replace editionable trigger halodb.trg_mpd_substance_group_substance_last_modified before
    insert or update on halodb.mpd_substance_group_substance
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_substance_group_substance_last_modified disable;


-- sqlcl_snapshot {"hash":"ffa0edc3efc4f1d1025622ddbe500ad3f46e298c","type":"TRIGGER","name":"TRG_MPD_SUBSTANCE_GROUP_SUBSTANCE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}