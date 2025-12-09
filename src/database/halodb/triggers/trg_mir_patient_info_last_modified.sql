create or replace editionable trigger halodb.trg_mir_patient_info_last_modified before
    insert or update on halodb.mir_patient_info
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_patient_info_last_modified enable;


-- sqlcl_snapshot {"hash":"f078efd74c6f239151984096c028105a01277ba3","type":"TRIGGER","name":"TRG_MIR_PATIENT_INFO_LAST_MODIFIED","schemaName":"HALODB","sxml":""}