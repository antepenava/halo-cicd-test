create or replace editionable trigger halodb.trg_mpd_st_source_deleted before
    delete on halodb.mpd_st_source
    for each row
begin
    insert into mpd_st_source_delete_log (
        pk,
        mpd_st_source_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_st_source_delete_log_pk.nextval,
               :old.mpd_st_source_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_st_source_deleted enable;


-- sqlcl_snapshot {"hash":"a4b194400944b266759b8c8a7eb1e51cabedd295","type":"TRIGGER","name":"TRG_MPD_ST_SOURCE_DELETED","schemaName":"HALODB","sxml":""}