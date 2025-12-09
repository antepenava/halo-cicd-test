create or replace editionable trigger halodb.trg_mir_patient_info_code_choice_deleted before
    delete on halodb.mir_patient_info_code_choice
    for each row
begin
    insert into mir_patient_info_code_choice_delete_log (
        pk,
        mir_patient_info_code_choice_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_patient_info_code_choice_delete_log_pk.nextval,
               :old.mir_patient_info_code_choice_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_patient_info_code_choice_deleted enable;


-- sqlcl_snapshot {"hash":"b0e89c0295e4d75b0e48731cdb59df86d14f0562","type":"TRIGGER","name":"TRG_MIR_PATIENT_INFO_CODE_CHOICE_DELETED","schemaName":"HALODB","sxml":""}