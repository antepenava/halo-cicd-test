create or replace editionable trigger halodb.trg_mpd_sp_link_mp_pp_deleted before
    delete on halodb.mpd_sp_link_mp_pp
    for each row
begin
    insert into mpd_sp_link_mp_pp_delete_log (
        pk,
        mpd_sp_link_mp_pp_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_sp_link_mp_pp_delete_log_pk.nextval,
               :old.mpd_sp_link_mp_pp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_sp_link_mp_pp_deleted enable;


-- sqlcl_snapshot {"hash":"832d3583dd652d637b2e1ed3849636e146260a93","type":"TRIGGER","name":"TRG_MPD_SP_LINK_MP_PP_DELETED","schemaName":"HALODB","sxml":""}