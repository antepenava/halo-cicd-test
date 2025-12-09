create or replace editionable trigger halodb.trg_mir_patient_info_code_choice_last_modified before
    insert or update on halodb.mir_patient_info_code_choice
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_patient_info_code_choice_last_modified enable;


-- sqlcl_snapshot {"hash":"166083f512514de026faeaf17e24c691ec64b77a","type":"TRIGGER","name":"TRG_MIR_PATIENT_INFO_CODE_CHOICE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}