create or replace editionable trigger halodb.trg_meddra_smq_config_last_modified before
    insert or update on halodb.meddra_smq_config
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_smq_config_last_modified enable;


-- sqlcl_snapshot {"hash":"43308fbe81fbd9eea567883f276626e028b09cca","type":"TRIGGER","name":"TRG_MEDDRA_SMQ_CONFIG_LAST_MODIFIED","schemaName":"HALODB","sxml":""}