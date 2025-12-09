create or replace editionable trigger halodb.trg_mir_eudamed_ref_multi_dev_last_modified before
    insert or update on halodb.mir_eudamed_ref_multi_dev
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_eudamed_ref_multi_dev_last_modified enable;


-- sqlcl_snapshot {"hash":"2cc3c7ac818a4dff5542c2e56b22554b04acafb8","type":"TRIGGER","name":"TRG_MIR_EUDAMED_REF_MULTI_DEV_LAST_MODIFIED","schemaName":"HALODB","sxml":""}