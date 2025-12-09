create or replace editionable trigger halodb.trg_mpd_mp_pp_ing_last_modified before
    insert or update on halodb.mpd_mp_pp_ing
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_pp_ing_last_modified disable;


-- sqlcl_snapshot {"hash":"5981b20d1375c1872b642410af725f3da4399018","type":"TRIGGER","name":"TRG_MPD_MP_PP_ING_LAST_MODIFIED","schemaName":"HALODB","sxml":""}