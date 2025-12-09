create or replace editionable trigger halodb.trg_mpd_st_mfl_last_modified before
    insert or update on halodb.mpd_st_mfl
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_st_mfl_last_modified enable;


-- sqlcl_snapshot {"hash":"1496b330d0c90f2f96a8f36c0e0003235427e871","type":"TRIGGER","name":"TRG_MPD_ST_MFL_LAST_MODIFIED","schemaName":"HALODB","sxml":""}