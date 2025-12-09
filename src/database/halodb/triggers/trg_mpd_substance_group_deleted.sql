create or replace editionable trigger halodb.trg_mpd_substance_group_deleted before
    delete on halodb.mpd_substance_group
    for each row
begin
    insert into mpd_substance_group_delete_log (
        pk,
        mpd_substance_group_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_substance_group_delete_log_pk.nextval,
               :old.mpd_substance_group_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_substance_group_deleted enable;


-- sqlcl_snapshot {"hash":"7c2e763fc3e3066f287426a96e6e7720b197aff7","type":"TRIGGER","name":"TRG_MPD_SUBSTANCE_GROUP_DELETED","schemaName":"HALODB","sxml":""}