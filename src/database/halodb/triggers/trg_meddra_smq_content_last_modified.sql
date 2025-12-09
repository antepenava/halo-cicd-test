create or replace editionable trigger halodb.trg_meddra_smq_content_last_modified before
    insert or update on halodb.meddra_smq_content
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_smq_content_last_modified enable;


-- sqlcl_snapshot {"hash":"55f147bc1fe9ca226e9fb464e987fd5df7cc2158","type":"TRIGGER","name":"TRG_MEDDRA_SMQ_CONTENT_LAST_MODIFIED","schemaName":"HALODB","sxml":""}