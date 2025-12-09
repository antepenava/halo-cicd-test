create or replace editionable trigger halodb.trg_mpd_device_devid_deleted before
    delete on halodb.mpd_device_devid
    for each row
begin
    insert into mpd_device_devid_delete_log (
        pk,
        mpd_device_devid_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_device_devid_delete_log_pk.nextval,
               :old.mpd_device_devid_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_device_devid_deleted enable;


-- sqlcl_snapshot {"hash":"743030cdbae9cabc0d1c38a883bed92993080068","type":"TRIGGER","name":"TRG_MPD_DEVICE_DEVID_DELETED","schemaName":"HALODB","sxml":""}