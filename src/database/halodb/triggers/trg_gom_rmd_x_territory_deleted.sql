create or replace editionable trigger halodb.trg_gom_rmd_x_territory_deleted before
    delete on halodb.gom_rmd_x_territory
    for each row
begin
    insert into gom_rmd_x_territory_delete_log (
        pk,
        gom_rmd_x_territory_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_rmd_x_territory_delete_log_pk.nextval,
               :old.rxt_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_rmd_x_territory_deleted enable;


-- sqlcl_snapshot {"hash":"a32f7e22e2257ec6624f47054b77ac05517cdbcc","type":"TRIGGER","name":"TRG_GOM_RMD_X_TERRITORY_DELETED","schemaName":"HALODB","sxml":""}