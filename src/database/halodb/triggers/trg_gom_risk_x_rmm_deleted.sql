create or replace editionable trigger halodb.trg_gom_risk_x_rmm_deleted before
    delete on halodb.gom_risk_x_rmm
    for each row
begin
    insert into gom_risk_x_rmm_delete_log (
        pk,
        gom_risk_x_rmm_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_risk_x_rmm_delete_log_pk.nextval,
               :old.rxr_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_risk_x_rmm_deleted enable;


-- sqlcl_snapshot {"hash":"a4b3f05b7b9a1c8f1af84c940b19d93948271833","type":"TRIGGER","name":"TRG_GOM_RISK_X_RMM_DELETED","schemaName":"HALODB","sxml":""}