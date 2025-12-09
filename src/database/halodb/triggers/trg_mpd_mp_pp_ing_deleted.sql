create or replace editionable trigger halodb.trg_mpd_mp_pp_ing_deleted before
    delete on halodb.mpd_mp_pp_ing
    for each row
begin
    insert into mpd_mp_pp_ing_delete_log (
        pk,
        mpd_mp_pp_ing_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_pp_ing_delete_log_pk.nextval,
               :old.mpd_mp_pp_ing_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_pp_ing_deleted enable;


-- sqlcl_snapshot {"hash":"754e89cc21f363ea277f075aba7da13243dabb20","type":"TRIGGER","name":"TRG_MPD_MP_PP_ING_DELETED","schemaName":"HALODB","sxml":""}