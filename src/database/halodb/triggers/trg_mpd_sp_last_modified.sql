create or replace editionable trigger halodb.trg_mpd_sp_last_modified before
    insert or update on halodb.mpd_sp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_sp_last_modified enable;


-- sqlcl_snapshot {"hash":"54e5112b98646ea03576dfb6a908e554d267c00f","type":"TRIGGER","name":"TRG_MPD_SP_LAST_MODIFIED","schemaName":"HALODB","sxml":""}