create or replace editionable trigger halodb.trg_mir_mfr_ref_multi_dev_last_modified before
    insert or update on halodb.mir_mfr_ref_multi_dev
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_mfr_ref_multi_dev_last_modified enable;


-- sqlcl_snapshot {"hash":"f5def2bff18a89845385a7e87d7f902df391d352","type":"TRIGGER","name":"TRG_MIR_MFR_REF_MULTI_DEV_LAST_MODIFIED","schemaName":"HALODB","sxml":""}