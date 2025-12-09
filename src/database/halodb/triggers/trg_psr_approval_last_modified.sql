create or replace editionable trigger halodb.trg_psr_approval_last_modified before
    insert or update on halodb.psr_approval
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_psr_approval_last_modified enable;


-- sqlcl_snapshot {"hash":"c52f6ea216d87c94b4ee777b8651cffd61189c80","type":"TRIGGER","name":"TRG_PSR_APPROVAL_LAST_MODIFIED","schemaName":"HALODB","sxml":""}