create or replace editionable trigger halodb.trg_mir_mfr_investigation_deleted before
    delete on halodb.mir_mfr_investigation
    for each row
begin
    insert into mir_mfr_investigation_delete_log (
        pk,
        mir_mfr_investigation_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_mfr_investigation_delete_log_pk.nextval,
               :old.mir_mfr_investigation_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_mfr_investigation_deleted enable;


-- sqlcl_snapshot {"hash":"b8ae8a54743cbe7fac5313140ce1f58f5f174b85","type":"TRIGGER","name":"TRG_MIR_MFR_INVESTIGATION_DELETED","schemaName":"HALODB","sxml":""}