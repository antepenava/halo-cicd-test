create or replace editionable trigger halodb.trg_mpd_substance_name_misspelling_last_modified before
    insert or update on halodb.mpd_substance_name_misspelling
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_substance_name_misspelling_last_modified enable;


-- sqlcl_snapshot {"hash":"3a88092ed8ea61e67f863de175226720f329f66e","type":"TRIGGER","name":"TRG_MPD_SUBSTANCE_NAME_MISSPELLING_LAST_MODIFIED","schemaName":"HALODB","sxml":""}