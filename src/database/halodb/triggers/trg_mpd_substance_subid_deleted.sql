create or replace editionable trigger halodb.trg_mpd_substance_subid_deleted before
    delete on halodb.mpd_substance_subid
    for each row
begin
    insert into mpd_substance_subid_delete_log (
        pk,
        mpd_substance_subid_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_substance_subid_delete_log_pk.nextval,
               :old.mpd_substance_subid_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_substance_subid_deleted enable;


-- sqlcl_snapshot {"hash":"42f266ed3b6e9454b44c653e4bea24fe27dddfcf","type":"TRIGGER","name":"TRG_MPD_SUBSTANCE_SUBID_DELETED","schemaName":"HALODB","sxml":""}