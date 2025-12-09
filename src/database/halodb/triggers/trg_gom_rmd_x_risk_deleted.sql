create or replace editionable trigger halodb.trg_gom_rmd_x_risk_deleted before
    delete on halodb.gom_rmd_x_risk
    for each row
begin
    insert into gom_rmd_x_risk_delete_log (
        pk,
        gom_rmd_x_risk_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_rmd_x_risk_delete_log_pk.nextval,
               :old.rxr_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_rmd_x_risk_deleted enable;


-- sqlcl_snapshot {"hash":"66539324e94cce6e5fabf6376201da2afcc100fe","type":"TRIGGER","name":"TRG_GOM_RMD_X_RISK_DELETED","schemaName":"HALODB","sxml":""}