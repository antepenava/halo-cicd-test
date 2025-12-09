create or replace editionable trigger halodb.trg_mpd_pi_misspelling_deleted before
    delete on halodb.mpd_pi_misspelling
    for each row
begin
    insert into mpd_pi_misspelling_delete_log (
        pk,
        mpd_pi_misspelling_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_pi_misspelling_delete_log_pk.nextval,
               :old.mpd_pi_misspelling_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_pi_misspelling_deleted enable;


-- sqlcl_snapshot {"hash":"a69e3884a35bb328517a281c17fa1a3ddf3874a8","type":"TRIGGER","name":"TRG_MPD_PI_MISSPELLING_DELETED","schemaName":"HALODB","sxml":""}