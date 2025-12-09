create or replace editionable trigger halodb.trg_mpd_mp_pp_phpid_deleted before
    delete on halodb.mpd_mp_pp_phpid
    for each row
begin
    insert into mpd_mp_pp_phpid_delete_log (
        pk,
        mpd_mp_pp_phpid_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_pp_phpid_delete_log_pk.nextval,
               :old.mpd_mp_pp_phpid_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_pp_phpid_deleted enable;


-- sqlcl_snapshot {"hash":"bda2f4d0a8dc8b465a2bb44641a1551876a422be","type":"TRIGGER","name":"TRG_MPD_MP_PP_PHPID_DELETED","schemaName":"HALODB","sxml":""}