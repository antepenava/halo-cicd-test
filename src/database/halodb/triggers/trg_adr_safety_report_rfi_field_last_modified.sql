create or replace editionable trigger halodb.trg_adr_safety_report_rfi_field_last_modified before
    insert or update on halodb.adr_safety_report_rfi_field
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_adr_safety_report_rfi_field_last_modified enable;


-- sqlcl_snapshot {"hash":"dc2aa025deb7385894f56a2f3b408689ba4197a9","type":"TRIGGER","name":"TRG_ADR_SAFETY_REPORT_RFI_FIELD_LAST_MODIFIED","schemaName":"HALODB","sxml":""}