create or replace editionable trigger halodb.trg_mir_mfr_inv_last_modified before
    insert or update on halodb.mir_mfr_investigation
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_mfr_inv_last_modified enable;


-- sqlcl_snapshot {"hash":"e903e0d9878291dfb929e45499f7766901992ff4","type":"TRIGGER","name":"TRG_MIR_MFR_INV_LAST_MODIFIED","schemaName":"HALODB","sxml":""}