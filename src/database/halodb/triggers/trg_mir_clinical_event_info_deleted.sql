create or replace editionable trigger halodb.trg_mir_clinical_event_info_deleted before
    delete on halodb.mir_clinical_event_info
    for each row
begin
    insert into mir_clinical_event_info_delete_log (
        pk,
        mir_clinical_event_info_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_clinical_event_info_delete_log_pk.nextval,
               :old.mir_clinical_event_info_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_clinical_event_info_deleted enable;


-- sqlcl_snapshot {"hash":"05c77744a1c353ecec40bda16b989734d47c137f","type":"TRIGGER","name":"TRG_MIR_CLINICAL_EVENT_INFO_DELETED","schemaName":"HALODB","sxml":""}