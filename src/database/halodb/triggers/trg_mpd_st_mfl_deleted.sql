create or replace editionable trigger halodb.trg_mpd_st_mfl_deleted before
    delete on halodb.mpd_st_mfl
    for each row
begin
    insert into mpd_st_mfl_delete_log (
        pk,
        mpd_st_mfl_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_st_mfl_delete_log_pk.nextval,
               :old.mpd_st_mfl_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_st_mfl_deleted enable;


-- sqlcl_snapshot {"hash":"3dc0d8bf87762c3972b3fdcc3fda01c0ad52db61","type":"TRIGGER","name":"TRG_MPD_ST_MFL_DELETED","schemaName":"HALODB","sxml":""}