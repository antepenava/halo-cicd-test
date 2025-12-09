create or replace editionable trigger halodb.trg_mir_nca_ref_multi_dev_last_modified before
    insert or update on halodb.mir_nca_ref_multi_dev
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_nca_ref_multi_dev_last_modified enable;


-- sqlcl_snapshot {"hash":"8d5cd92a18dfb3b8ac0996e3133848fc49a132ba","type":"TRIGGER","name":"TRG_MIR_NCA_REF_MULTI_DEV_LAST_MODIFIED","schemaName":"HALODB","sxml":""}