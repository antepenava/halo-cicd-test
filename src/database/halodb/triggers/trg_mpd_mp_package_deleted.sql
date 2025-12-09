create or replace editionable trigger halodb.trg_mpd_mp_package_deleted before
    delete on halodb.mpd_mp_package
    for each row
begin
    insert into mpd_mp_package_delete_log (
        pk,
        mpd_mp_package_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_package_delete_log_pk.nextval,
               :old.mpd_mp_package_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_package_deleted enable;


-- sqlcl_snapshot {"hash":"184415dd6b92647cfee776c8d191576b71b065bf","type":"TRIGGER","name":"TRG_MPD_MP_PACKAGE_DELETED","schemaName":"HALODB","sxml":""}