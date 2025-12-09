create or replace editionable trigger halodb.trg_mpd_sci_ing_grp_deleted before
    delete on halodb.mpd_sci_ing_grp
    for each row
begin
    insert into mpd_sci_ing_grp_delete_log (
        pk,
        mpd_sci_ing_grp_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_sci_ing_grp_delete_log_pk.nextval,
               :old.mpd_sci_ing_grp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_sci_ing_grp_deleted enable;


-- sqlcl_snapshot {"hash":"28fc1bb6fed6eda58e1d8dc8eab48b7b9ba4dfdc","type":"TRIGGER","name":"TRG_MPD_SCI_ING_GRP_DELETED","schemaName":"HALODB","sxml":""}