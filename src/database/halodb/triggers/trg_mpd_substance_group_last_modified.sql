create or replace editionable trigger halodb.trg_mpd_substance_group_last_modified before
    insert or update on halodb.mpd_substance_group
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_substance_group_last_modified disable;


-- sqlcl_snapshot {"hash":"ec1047cba5981abc87da76b1e5f7bfffe03fb2c8","type":"TRIGGER","name":"TRG_MPD_SUBSTANCE_GROUP_LAST_MODIFIED","schemaName":"HALODB","sxml":""}