create or replace editionable trigger halodb.trg_mpd_pi_link_device_deleted before
    delete on halodb.mpd_pi_link_device
    for each row
begin
    insert into mpd_pi_link_device_delete_log (
        pk,
        mpd_pi_link_device_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_pi_link_device_delete_log_pk.nextval,
               :old.mpd_pi_link_device_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_pi_link_device_deleted enable;


-- sqlcl_snapshot {"hash":"23137a9e80c559b65eace3ade11190c48bd0ef00","type":"TRIGGER","name":"TRG_MPD_PI_LINK_DEVICE_DELETED","schemaName":"HALODB","sxml":""}