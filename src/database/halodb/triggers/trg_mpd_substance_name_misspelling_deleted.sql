create or replace editionable trigger halodb.trg_mpd_substance_name_misspelling_deleted before
    delete on halodb.mpd_substance_name_misspelling
    for each row
begin
    insert into mpd_substance_name_misspelling_delete_log (
        pk,
        mpd_substance_name_misspelling_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_substance_name_misspelling_delete_log_pk.nextval,
               :old.mpd_substance_name_misspelling_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_substance_name_misspelling_deleted enable;


-- sqlcl_snapshot {"hash":"8ec18a36c1ef497bbda851d2a1ea7dc083bdab2f","type":"TRIGGER","name":"TRG_MPD_SUBSTANCE_NAME_MISSPELLING_DELETED","schemaName":"HALODB","sxml":""}