create or replace editionable trigger halodb.trg_adr_safety_report_rfi_deleted before
    delete on halodb.adr_safety_report_rfi
    for each row
begin
    insert into adr_safety_report_rfi_delete_log (
        pk,
        adr_safety_report_rfi_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_adr_safety_report_rfi_delete_log_pk.nextval,
               :old.adr_safety_report_rfi_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_adr_safety_report_rfi_deleted enable;


-- sqlcl_snapshot {"hash":"3bb4b6cdd9aaba532f20d178bb298c59acd46293","type":"TRIGGER","name":"TRG_ADR_SAFETY_REPORT_RFI_DELETED","schemaName":"HALODB","sxml":""}