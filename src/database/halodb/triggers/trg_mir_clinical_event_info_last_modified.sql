create or replace editionable trigger halodb.trg_mir_clinical_event_info_last_modified before
    insert or update on halodb.mir_clinical_event_info
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_clinical_event_info_last_modified enable;


-- sqlcl_snapshot {"hash":"62b6ac720380a9898dc8aceb9c3711136907939d","type":"TRIGGER","name":"TRG_MIR_CLINICAL_EVENT_INFO_LAST_MODIFIED","schemaName":"HALODB","sxml":""}