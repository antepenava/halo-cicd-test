create or replace editionable trigger halodb.trg_mpd_sp_ing_deleted before
    delete on halodb.mpd_sp_ing
    for each row
begin
    insert into mpd_sp_ing_delete_log (
        pk,
        mpd_sp_ing_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_sp_ing_delete_log_pk.nextval,
               :old.mpd_sp_ing_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_sp_ing_deleted enable;


-- sqlcl_snapshot {"hash":"baa5e43cd98748441b56fffcf151bdc08d3ead21","type":"TRIGGER","name":"TRG_MPD_SP_ING_DELETED","schemaName":"HALODB","sxml":""}