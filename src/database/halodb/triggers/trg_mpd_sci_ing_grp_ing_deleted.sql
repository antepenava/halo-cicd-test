create or replace editionable trigger halodb.trg_mpd_sci_ing_grp_ing_deleted before
    delete on halodb.mpd_sci_ing_grp_ing
    for each row
begin
    insert into mpd_sci_ing_grp_ing_delete_log (
        pk,
        mpd_sci_ing_grp_ing_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_sci_ing_grp_ing_delete_log_pk.nextval,
               :old.mpd_sci_ing_grp_ing_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_sci_ing_grp_ing_deleted enable;


-- sqlcl_snapshot {"hash":"d82ded60544c97c8829a644b36113ca8c9dc7d64","type":"TRIGGER","name":"TRG_MPD_SCI_ING_GRP_ING_DELETED","schemaName":"HALODB","sxml":""}