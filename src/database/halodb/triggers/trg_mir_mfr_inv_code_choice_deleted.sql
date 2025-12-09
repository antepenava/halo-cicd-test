create or replace editionable trigger halodb.trg_mir_mfr_inv_code_choice_deleted before
    delete on halodb.mir_mfr_inv_code_choice
    for each row
begin
    insert into mir_mfr_inv_code_choice_delete_log (
        pk,
        mir_mfr_inv_code_choice_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_mfr_inv_code_choice_delete_log_pk.nextval,
               :old.mir_mfr_inv_code_choice_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_mfr_inv_code_choice_deleted enable;


-- sqlcl_snapshot {"hash":"622f93b4fef1044ddb325f17a06b1bb6f3956298","type":"TRIGGER","name":"TRG_MIR_MFR_INV_CODE_CHOICE_DELETED","schemaName":"HALODB","sxml":""}