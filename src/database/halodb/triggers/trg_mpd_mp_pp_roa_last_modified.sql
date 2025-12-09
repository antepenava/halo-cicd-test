create or replace editionable trigger halodb.trg_mpd_mp_pp_roa_last_modified before
    insert or update on halodb.mpd_mp_pp_roa
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_pp_roa_last_modified enable;


-- sqlcl_snapshot {"hash":"010a01b4c2c5a338b0f93e09414b78766a3d03f9","type":"TRIGGER","name":"TRG_MPD_MP_PP_ROA_LAST_MODIFIED","schemaName":"HALODB","sxml":""}