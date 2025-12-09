create or replace editionable trigger halodb.trg_adr_safety_report_rfi_last_modified before
    insert or update on halodb.adr_safety_report_rfi
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_adr_safety_report_rfi_last_modified enable;


-- sqlcl_snapshot {"hash":"842a1e6af2df39eb4ae1b86282290d877088209e","type":"TRIGGER","name":"TRG_ADR_SAFETY_REPORT_RFI_LAST_MODIFIED","schemaName":"HALODB","sxml":""}