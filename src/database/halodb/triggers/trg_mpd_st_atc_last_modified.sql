create or replace editionable trigger halodb.trg_mpd_st_atc_last_modified before
    insert or update on halodb.mpd_st_atc
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_st_atc_last_modified enable;


-- sqlcl_snapshot {"hash":"9f9a5881b6dd9dbbf7a69395a720766527001580","type":"TRIGGER","name":"TRG_MPD_ST_ATC_LAST_MODIFIED","schemaName":"HALODB","sxml":""}