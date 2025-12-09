create or replace editionable trigger halodb.trg_gom_dev_mfr_inv_code_choice_last_modified before
    insert or update on halodb.gom_dev_mfr_inv_code_choice
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_dev_mfr_inv_code_choice_last_modified enable;


-- sqlcl_snapshot {"hash":"b3cd1abbe6f35389523ac94ce9d559c244e30769","type":"TRIGGER","name":"TRG_GOM_DEV_MFR_INV_CODE_CHOICE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}