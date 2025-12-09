create or replace editionable trigger halodb.trg_mpd_mp_prev_dev_prd_deleted before
    delete on halodb.mpd_mp_prev_dev_prd
    for each row
begin
    insert into mpd_mp_prev_dev_prd_delete_log (
        pk,
        mpd_mp_prev_dev_prd_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_prev_dev_prd_delete_log_pk.nextval,
               :old.mpd_mp_prev_dev_prd_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_prev_dev_prd_deleted enable;


-- sqlcl_snapshot {"hash":"fa0a18c717a383f024b5fb4d01b55f1c842fbc1a","type":"TRIGGER","name":"TRG_MPD_MP_PREV_DEV_PRD_DELETED","schemaName":"HALODB","sxml":""}