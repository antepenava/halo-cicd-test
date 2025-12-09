create or replace editionable trigger halodb.trg_mpd_message_deleted before
    delete on halodb.mpd_message
    for each row
begin
    insert into mpd_message_delete_log (
        pk,
        mpd_message_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_message_delete_log_pk.nextval,
               :old.mpd_message_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_message_deleted enable;


-- sqlcl_snapshot {"hash":"ea798d67c5b28bf8223adece67dc8f7ca1852e7d","type":"TRIGGER","name":"TRG_MPD_MESSAGE_DELETED","schemaName":"HALODB","sxml":""}