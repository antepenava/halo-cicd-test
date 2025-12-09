create or replace editionable trigger halodb.trg_sae_batch_last_modified before
    insert or update on halodb.sae_batch
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_sae_batch_last_modified enable;


-- sqlcl_snapshot {"hash":"3de27e49548e8ad8f7721d6b85692b0c992ef768","type":"TRIGGER","name":"TRG_SAE_BATCH_LAST_MODIFIED","schemaName":"HALODB","sxml":""}