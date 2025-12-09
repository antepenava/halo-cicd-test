create or replace editionable trigger halodb.trg_mpd_mp_pp_roa_deleted before
    delete on halodb.mpd_mp_pp_roa
    for each row
begin
    insert into mpd_mp_pp_roa_delete_log (
        pk,
        mpd_mp_pp_roa_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_pp_roa_delete_log_pk.nextval,
               :old.mpd_mp_pp_roa_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_pp_roa_deleted enable;


-- sqlcl_snapshot {"hash":"162fcc573001b3af79475c750002701468a7a6d2","type":"TRIGGER","name":"TRG_MPD_MP_PP_ROA_DELETED","schemaName":"HALODB","sxml":""}