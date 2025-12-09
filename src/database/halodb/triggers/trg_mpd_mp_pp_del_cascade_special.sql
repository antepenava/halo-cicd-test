create or replace editionable trigger halodb.trg_mpd_mp_pp_del_cascade_special before
    delete on halodb.mpd_mp_pp
    for each row
declare
    pragma autonomous_transaction;
begin
    delete from mpd_sp_link_mp_pp
    where
        mpd_mp_pp_id = :old.mpd_mp_pp_id;

    delete from mpd_mp_pp_ing
    where
        mpd_mp_pp_id = :old.mpd_mp_pp_id;

    delete from mpd_mp_pp_roa
    where
        mpd_mp_pp_id = :old.mpd_mp_pp_id;

    commit;
end;
/

alter trigger halodb.trg_mpd_mp_pp_del_cascade_special disable;


-- sqlcl_snapshot {"hash":"b7219051bbb313291a3e64dfc43cf4354ec7f79a","type":"TRIGGER","name":"TRG_MPD_MP_PP_DEL_CASCADE_SPECIAL","schemaName":"HALODB","sxml":""}