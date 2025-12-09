create or replace editionable trigger halodb.trg_mir_clinical_event_info_code_choice_last_modified before
    insert or update on halodb.mir_clinical_event_info_code_choice
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_clinical_event_info_code_choice_last_modified enable;


-- sqlcl_snapshot {"hash":"4bbb513ebb4f48ef02c4fc3f63fce83d96078288","type":"TRIGGER","name":"TRG_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}