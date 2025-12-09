create or replace editionable trigger halodb.trg_mpd_mp_mpid_deleted before
    delete on halodb.mpd_mp_mpid
    for each row
begin
    insert into mpd_mp_mpid_delete_log (
        pk,
        mpd_mp_mpid_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_mpid_delete_log_pk.nextval,
               :old.mpd_mp_mpid_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_mpid_deleted enable;


-- sqlcl_snapshot {"hash":"ea912e4dff1076ca7520ed7666f4b3039973b8ec","type":"TRIGGER","name":"TRG_MPD_MP_MPID_DELETED","schemaName":"HALODB","sxml":""}