create or replace editionable trigger halodb.trg_mir_clinical_event_info_code_choice_deleted before
    delete on halodb.mir_clinical_event_info_code_choice
    for each row
begin
    insert into mir_clinical_event_info_code_choice_delete_log (
        pk,
        mir_clinical_event_info_code_choice_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_clinical_event_info_code_choice_delete_log_pk.nextval,
               :old.mir_clinical_event_info_code_choice_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_clinical_event_info_code_choice_deleted enable;


-- sqlcl_snapshot {"hash":"0712f1cbb433317680ba6687e0e47427c3a90bdd","type":"TRIGGER","name":"TRG_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_DELETED","schemaName":"HALODB","sxml":""}