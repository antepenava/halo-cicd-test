create or replace editionable trigger halodb.trg_mpd_mp_atc_deleted before
    delete on halodb.mpd_mp_atc
    for each row
begin
    insert into mpd_mp_atc_delete_log (
        pk,
        mpd_mp_atc_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_atc_delete_log_pk.nextval,
               :old.mpd_mp_atc_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_atc_deleted enable;


-- sqlcl_snapshot {"hash":"6c2ab10cede7223fdc8296356ea3322b5abdf8e4","type":"TRIGGER","name":"TRG_MPD_MP_ATC_DELETED","schemaName":"HALODB","sxml":""}