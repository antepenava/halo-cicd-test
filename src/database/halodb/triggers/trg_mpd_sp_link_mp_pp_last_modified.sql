create or replace editionable trigger halodb.trg_mpd_sp_link_mp_pp_last_modified before
    insert or update on halodb.mpd_sp_link_mp_pp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_sp_link_mp_pp_last_modified enable;


-- sqlcl_snapshot {"hash":"7049615c66e22b684362758bb2344a7113af6dda","type":"TRIGGER","name":"TRG_MPD_SP_LINK_MP_PP_LAST_MODIFIED","schemaName":"HALODB","sxml":""}