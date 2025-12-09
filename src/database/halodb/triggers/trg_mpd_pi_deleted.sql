create or replace editionable trigger halodb.trg_mpd_pi_deleted before
    delete on halodb.mpd_pi
    for each row
begin
    insert into mpd_pi_delete_log (
        pk,
        mpd_pi_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_pi_delete_log_pk.nextval,
               :old.mpd_pi_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_pi_deleted enable;


-- sqlcl_snapshot {"hash":"1a96516615dc096497c87392031b4083cf398055","type":"TRIGGER","name":"TRG_MPD_PI_DELETED","schemaName":"HALODB","sxml":""}