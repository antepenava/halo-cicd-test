create or replace editionable trigger halodb.trg_gom_orgentities_last_modified before
    insert or update on halodb.gom_orgentities
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_orgentities_last_modified enable;


-- sqlcl_snapshot {"hash":"a3886732f3489f0fde878df301286c52cb07b20e","type":"TRIGGER","name":"TRG_GOM_ORGENTITIES_LAST_MODIFIED","schemaName":"HALODB","sxml":""}