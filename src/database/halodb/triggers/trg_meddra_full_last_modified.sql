create or replace editionable trigger halodb.trg_meddra_full_last_modified before
    insert or update on halodb.meddra_full
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_full_last_modified enable;


-- sqlcl_snapshot {"hash":"b2e9f98afa005666ce9c7755f7fc9a1ac8104964","type":"TRIGGER","name":"TRG_MEDDRA_FULL_LAST_MODIFIED","schemaName":"HALODB","sxml":""}