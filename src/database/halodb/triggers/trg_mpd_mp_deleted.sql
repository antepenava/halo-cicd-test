create or replace editionable trigger halodb.trg_mpd_mp_deleted before
    delete on halodb.mpd_mp
    for each row
begin
    insert into mpd_mp_delete_log (
        pk,
        mpd_mp_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_delete_log_pk.nextval,
               :old.mpd_mp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_deleted enable;


-- sqlcl_snapshot {"hash":"ca43383065a9f304828bc5d971fc4c8d7cbe81f6","type":"TRIGGER","name":"TRG_MPD_MP_DELETED","schemaName":"HALODB","sxml":""}