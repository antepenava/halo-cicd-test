create or replace editionable trigger halodb.trg_gom_agreements_last_modified before
    insert or update on halodb.gom_agreements
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_agreements_last_modified enable;


-- sqlcl_snapshot {"hash":"c3c2b9f1c9a04af0b98b8138e2c987c991138ebe","type":"TRIGGER","name":"TRG_GOM_AGREEMENTS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}