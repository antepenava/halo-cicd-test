create or replace editionable trigger halodb.trg_mpd_device_batch_deleted before
    delete on halodb.mpd_device_batch
    for each row
begin
    insert into mpd_device_batch_delete_log (
        pk,
        mpd_device_batch_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_device_batch_delete_log_pk.nextval,
               :old.mpd_device_batch_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_device_batch_deleted enable;


-- sqlcl_snapshot {"hash":"2263a59c1c71a7648c3fd7fd79f73a5dd2b1f54c","type":"TRIGGER","name":"TRG_MPD_DEVICE_BATCH_DELETED","schemaName":"HALODB","sxml":""}