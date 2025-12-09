create or replace editionable trigger halodb.trg_gom_rmd_x_rmm_deleted before
    delete on halodb.gom_rmd_x_rmm
    for each row
begin
    insert into gom_rmd_x_rmm_delete_log (
        pk,
        gom_rmd_x_rmm_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_rmd_x_rmm_delete_log_pk.nextval,
               :old.rxr_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_rmd_x_rmm_deleted enable;


-- sqlcl_snapshot {"hash":"6937420fb0f9e8852ef99b6405d1f79a0735e66e","type":"TRIGGER","name":"TRG_GOM_RMD_X_RMM_DELETED","schemaName":"HALODB","sxml":""}