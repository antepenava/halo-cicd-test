create or replace editionable trigger halodb.trg_meddra_history_last_modified before
    insert or update on halodb.meddra_history
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_history_last_modified enable;


-- sqlcl_snapshot {"hash":"57aaa5ff61e32581ffe53c02a0081ed392a5294e","type":"TRIGGER","name":"TRG_MEDDRA_HISTORY_LAST_MODIFIED","schemaName":"HALODB","sxml":""}