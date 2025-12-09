create or replace editionable trigger halodb.trg_mir_sae_last_modified before
    insert or update on halodb.mir_sae
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_sae_last_modified enable;


-- sqlcl_snapshot {"hash":"86f736cdb7ff5a66141e5cfe8aacb139327247c2","type":"TRIGGER","name":"TRG_MIR_SAE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}