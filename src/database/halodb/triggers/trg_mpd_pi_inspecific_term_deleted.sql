create or replace editionable trigger halodb.trg_mpd_pi_inspecific_term_deleted before
    delete on halodb.mpd_pi_inspecific_term
    for each row
begin
    insert into mpd_pi_inspecific_term_delete_log (
        pk,
        mpd_pi_inspecific_term_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_pi_inspecific_term_delete_log_pk.nextval,
               :old.mpd_pi_inspecific_term_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_pi_inspecific_term_deleted enable;


-- sqlcl_snapshot {"hash":"eb5d8e10814ba3ca43e89f5fce67d61462d3949b","type":"TRIGGER","name":"TRG_MPD_PI_INSPECIFIC_TERM_DELETED","schemaName":"HALODB","sxml":""}