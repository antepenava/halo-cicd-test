create or replace editionable trigger halodb.trg_mpd_message_result_deleted before
    delete on halodb.mpd_message_result
    for each row
begin
    insert into mpd_message_result_delete_log (
        pk,
        mpd_message_result_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_message_result_delete_log_pk.nextval,
               :old.mpd_message_result_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_message_result_deleted enable;


-- sqlcl_snapshot {"hash":"5364d5e3390913203a765b78776478740074c0c6","type":"TRIGGER","name":"TRG_MPD_MESSAGE_RESULT_DELETED","schemaName":"HALODB","sxml":""}