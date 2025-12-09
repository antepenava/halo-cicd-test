create or replace editionable trigger halodb.trg_mpd_mp_pp_phpid_last_modified before
    insert or update on halodb.mpd_mp_pp_phpid
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_pp_phpid_last_modified enable;


-- sqlcl_snapshot {"hash":"d16c8f9aca530544ac1dcc3e30be8bd09190de68","type":"TRIGGER","name":"TRG_MPD_MP_PP_PHPID_LAST_MODIFIED","schemaName":"HALODB","sxml":""}