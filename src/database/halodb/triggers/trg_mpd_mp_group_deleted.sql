create or replace editionable trigger halodb.trg_mpd_mp_group_deleted before
    delete on halodb.mpd_mp_group
    for each row
begin
    insert into mpd_mp_group_delete_log (
        pk,
        mpd_mp_group_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_group_delete_log_pk.nextval,
               :old.mpd_mp_group_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_group_deleted enable;


-- sqlcl_snapshot {"hash":"a486ad4f3644db39a0fa38be002fb8ec0e8dd299","type":"TRIGGER","name":"TRG_MPD_MP_GROUP_DELETED","schemaName":"HALODB","sxml":""}