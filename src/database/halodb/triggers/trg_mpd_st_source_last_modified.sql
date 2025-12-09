create or replace editionable trigger halodb.trg_mpd_st_source_last_modified before
    insert or update on halodb.mpd_st_source
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_st_source_last_modified disable;


-- sqlcl_snapshot {"hash":"0b1ebdf824ab2739a0fe98780612fc8677cb2266","type":"TRIGGER","name":"TRG_MPD_ST_SOURCE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}