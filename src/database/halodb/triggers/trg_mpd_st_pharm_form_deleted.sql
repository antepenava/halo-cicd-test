create or replace editionable trigger halodb.trg_mpd_st_pharm_form_deleted before
    delete on halodb.mpd_st_pharm_form
    for each row
begin
    insert into mpd_st_pharm_form_delete_log (
        pk,
        mpd_st_pharm_form_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_st_pharm_form_delete_log_pk.nextval,
               :old.mpd_st_pharm_form_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_st_pharm_form_deleted enable;


-- sqlcl_snapshot {"hash":"d9abb6116194afafb3e0320d17944de20bf1fae4","type":"TRIGGER","name":"TRG_MPD_ST_PHARM_FORM_DELETED","schemaName":"HALODB","sxml":""}