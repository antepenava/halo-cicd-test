create or replace editionable trigger halodb.trg_psr_batch_last_modified before
    insert or update on halodb.psr_batch
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_psr_batch_last_modified enable;


-- sqlcl_snapshot {"hash":"8616246ea13ed7ff3a53dc982185ad455691811c","type":"TRIGGER","name":"TRG_PSR_BATCH_LAST_MODIFIED","schemaName":"HALODB","sxml":""}