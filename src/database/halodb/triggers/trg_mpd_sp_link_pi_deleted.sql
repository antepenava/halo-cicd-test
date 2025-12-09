create or replace editionable trigger halodb.trg_mpd_sp_link_pi_deleted before
    delete on halodb.mpd_sp_link_pi
    for each row
begin
    insert into mpd_sp_link_pi_delete_log (
        pk,
        mpd_sp_link_pi_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_sp_link_pi_delete_log_pk.nextval,
               :old.mpd_sp_link_pi_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_sp_link_pi_deleted enable;


-- sqlcl_snapshot {"hash":"b0ff6ce56ac89504305b6038480bd420786179a6","type":"TRIGGER","name":"TRG_MPD_SP_LINK_PI_DELETED","schemaName":"HALODB","sxml":""}