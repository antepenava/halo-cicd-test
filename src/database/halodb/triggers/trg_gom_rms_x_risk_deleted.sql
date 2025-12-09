create or replace editionable trigger halodb.trg_gom_rms_x_risk_deleted before
    delete on halodb.gom_rms_x_risk
    for each row
begin
    insert into gom_rms_x_risk_delete_log (
        pk,
        gom_rms_x_risk_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_rms_x_risk_delete_log_pk.nextval,
               :old.rxr_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_rms_x_risk_deleted enable;


-- sqlcl_snapshot {"hash":"2ce5ef25b7806a128482b6bbad154adaa26bd170","type":"TRIGGER","name":"TRG_GOM_RMS_X_RISK_DELETED","schemaName":"HALODB","sxml":""}