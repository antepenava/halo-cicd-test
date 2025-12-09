create or replace editionable trigger halodb.trg_mpd_mp_pp_deleted before
    delete on halodb.mpd_mp_pp
    for each row
begin
    insert into mpd_mp_pp_delete_log (
        pk,
        mpd_mp_pp_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_pp_delete_log_pk.nextval,
               :old.mpd_mp_pp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_pp_deleted enable;


-- sqlcl_snapshot {"hash":"27c043b774afb454b53f68911af44d0138772fb1","type":"TRIGGER","name":"TRG_MPD_MP_PP_DELETED","schemaName":"HALODB","sxml":""}