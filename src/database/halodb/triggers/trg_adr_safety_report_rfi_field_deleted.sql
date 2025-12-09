create or replace editionable trigger halodb.trg_adr_safety_report_rfi_field_deleted before
    delete on halodb.adr_safety_report_rfi_field
    for each row
begin
    insert into adr_safety_report_rfi_field_delete_log (
        pk,
        adr_safety_report_rfi_field_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_adr_safety_report_rfi_field_delete_log_pk.nextval,
               :old.adr_safety_report_rfi_field_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_adr_safety_report_rfi_field_deleted enable;


-- sqlcl_snapshot {"hash":"4852d1d5de2a6d10298bb8a5dbb216d8017f79d1","type":"TRIGGER","name":"TRG_ADR_SAFETY_REPORT_RFI_FIELD_DELETED","schemaName":"HALODB","sxml":""}