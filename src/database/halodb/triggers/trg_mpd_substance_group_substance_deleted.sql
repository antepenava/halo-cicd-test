create or replace editionable trigger halodb.trg_mpd_substance_group_substance_deleted before
    delete on halodb.mpd_substance_group_substance
    for each row
begin
    insert into mpd_substance_group_substance_delete_log (
        pk,
        mpd_substance_group_substance_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_substance_group_substance_delete_log_pk.nextval,
               :old.mpd_substance_group_substance_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_substance_group_substance_deleted enable;


-- sqlcl_snapshot {"hash":"968e131ca9ab0ab1dc9c560582defcf822727e14","type":"TRIGGER","name":"TRG_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETED","schemaName":"HALODB","sxml":""}