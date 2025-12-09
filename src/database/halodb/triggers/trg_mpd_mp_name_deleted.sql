create or replace editionable trigger halodb.trg_mpd_mp_name_deleted before
    delete on halodb.mpd_mp_name
    for each row
begin
    insert into mpd_mp_name_delete_log (
        pk,
        mpd_mp_name_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_name_delete_log_pk.nextval,
               :old.mpd_mp_name_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_name_deleted enable;


-- sqlcl_snapshot {"hash":"75d91741a343625131a73564a33a9a6e507421bf","type":"TRIGGER","name":"TRG_MPD_MP_NAME_DELETED","schemaName":"HALODB","sxml":""}