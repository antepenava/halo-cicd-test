create or replace editionable trigger halodb.trg_mir_mfr_inv_code_choice_last_modified before
    insert or update on halodb.mir_mfr_inv_code_choice
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_mfr_inv_code_choice_last_modified enable;


-- sqlcl_snapshot {"hash":"b8f0624e515598967c7f55b45aa263ee0c77d365","type":"TRIGGER","name":"TRG_MIR_MFR_INV_CODE_CHOICE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}