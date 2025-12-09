create or replace editionable trigger halodb.trg_mpd_device_deleted before
    delete on halodb.mpd_device
    for each row
begin
    insert into mpd_device_delete_log (
        pk,
        mpd_device_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_device_delete_log_pk.nextval,
               :old.mpd_device_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_device_deleted enable;


-- sqlcl_snapshot {"hash":"fa2a116be69a291c21e4623e18fe474fe99dfe54","type":"TRIGGER","name":"TRG_MPD_DEVICE_DELETED","schemaName":"HALODB","sxml":""}