create or replace editionable trigger halodb.trg_mpd_mp_license_deleted before
    delete on halodb.mpd_mp_license
    for each row
begin
    insert into mpd_mp_license_delete_log (
        pk,
        mpd_mp_license_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_license_delete_log_pk.nextval,
               :old.mpd_mp_license_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_license_deleted enable;


-- sqlcl_snapshot {"hash":"92450c3b1b5470e3295a67884104ba9cb2b5c0c1","type":"TRIGGER","name":"TRG_MPD_MP_LICENSE_DELETED","schemaName":"HALODB","sxml":""}