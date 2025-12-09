create or replace editionable trigger halodb.trg_mpd_st_atc_deleted before
    delete on halodb.mpd_st_atc
    for each row
begin
    insert into mpd_st_atc_delete_log (
        pk,
        mpd_st_atc_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_st_atc_delete_log_pk.nextval,
               :old.mpd_st_atc_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_st_atc_deleted enable;


-- sqlcl_snapshot {"hash":"9a95bf9f0452bc25a6898de6ea7889e0ef05ec6b","type":"TRIGGER","name":"TRG_MPD_ST_ATC_DELETED","schemaName":"HALODB","sxml":""}