create or replace editionable trigger halodb.trg_mpd_substance_subid_last_modified before
    insert or update on halodb.mpd_substance_subid
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_substance_subid_last_modified disable;


-- sqlcl_snapshot {"hash":"2a595eae6671a68077e3fcec60f531cbee40a9d1","type":"TRIGGER","name":"TRG_MPD_SUBSTANCE_SUBID_LAST_MODIFIED","schemaName":"HALODB","sxml":""}