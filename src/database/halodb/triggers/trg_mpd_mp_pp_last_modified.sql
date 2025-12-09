create or replace editionable trigger halodb.trg_mpd_mp_pp_last_modified before
    insert or update on halodb.mpd_mp_pp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_pp_last_modified disable;


-- sqlcl_snapshot {"hash":"aa476a30682464025dade1e41d050602e8ca42b6","type":"TRIGGER","name":"TRG_MPD_MP_PP_LAST_MODIFIED","schemaName":"HALODB","sxml":""}