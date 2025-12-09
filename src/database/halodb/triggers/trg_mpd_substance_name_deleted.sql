create or replace editionable trigger halodb.trg_mpd_substance_name_deleted before
    delete on halodb.mpd_substance_name
    for each row
begin
    insert into mpd_substance_name_delete_log (
        pk,
        mpd_substance_name_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_substance_name_delete_log_pk.nextval,
               :old.mpd_substance_name_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_substance_name_deleted enable;


-- sqlcl_snapshot {"hash":"b9166d2802b98d3a5fad0c1c6c8ee07acd25174a","type":"TRIGGER","name":"TRG_MPD_SUBSTANCE_NAME_DELETED","schemaName":"HALODB","sxml":""}