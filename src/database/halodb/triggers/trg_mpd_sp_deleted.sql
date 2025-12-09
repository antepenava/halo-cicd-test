create or replace editionable trigger halodb.trg_mpd_sp_deleted before
    delete on halodb.mpd_sp
    for each row
begin
    insert into mpd_sp_delete_log (
        pk,
        mpd_sp_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_sp_delete_log_pk.nextval,
               :old.mpd_sp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_sp_deleted enable;


-- sqlcl_snapshot {"hash":"0b21cc989516552cf1a4103f5f7cd3868afc4b21","type":"TRIGGER","name":"TRG_MPD_SP_DELETED","schemaName":"HALODB","sxml":""}