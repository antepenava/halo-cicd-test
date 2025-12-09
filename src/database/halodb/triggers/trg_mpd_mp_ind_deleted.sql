create or replace editionable trigger halodb.trg_mpd_mp_ind_deleted before
    delete on halodb.mpd_mp_ind
    for each row
begin
    insert into mpd_mp_ind_delete_log (
        pk,
        mpd_mp_ind_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_ind_delete_log_pk.nextval,
               :old.mpd_mp_ind_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_ind_deleted enable;


-- sqlcl_snapshot {"hash":"242e1fdd757517485a8a3313981b5ccac1baf267","type":"TRIGGER","name":"TRG_MPD_MP_IND_DELETED","schemaName":"HALODB","sxml":""}