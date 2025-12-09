create or replace editionable trigger halodb.trg_mpd_pi_link_mp_deleted before
    delete on halodb.mpd_pi_link_mp
    for each row
begin
    insert into mpd_pi_link_mp_delete_log (
        pk,
        mpd_pi_link_mp_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_pi_link_mp_delete_log_pk.nextval,
               :old.mpd_pi_link_mp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_pi_link_mp_deleted enable;


-- sqlcl_snapshot {"hash":"b2081da46b339f2dbd14f3e3ac457be6825761c1","type":"TRIGGER","name":"TRG_MPD_PI_LINK_MP_DELETED","schemaName":"HALODB","sxml":""}