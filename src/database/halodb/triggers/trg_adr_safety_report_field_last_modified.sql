create or replace editionable trigger halodb.trg_adr_safety_report_field_last_modified before
    insert or update on halodb.adr_safety_report_field
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_adr_safety_report_field_last_modified enable;


-- sqlcl_snapshot {"hash":"4ce0543c4f8c010336acdcfc6100f376e2fdaf61","type":"TRIGGER","name":"TRG_ADR_SAFETY_REPORT_FIELD_LAST_MODIFIED","schemaName":"HALODB","sxml":""}