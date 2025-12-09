create or replace editionable trigger halodb.trg_meddra_smq_list_last_modified before
    insert or update on halodb.meddra_smq_list
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_smq_list_last_modified enable;


-- sqlcl_snapshot {"hash":"d39fa9e0f2f01e9a182d47b040bf4c36d2569ba7","type":"TRIGGER","name":"TRG_MEDDRA_SMQ_LIST_LAST_MODIFIED","schemaName":"HALODB","sxml":""}