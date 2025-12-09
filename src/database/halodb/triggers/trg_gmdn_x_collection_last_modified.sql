create or replace editionable trigger halodb.trg_gmdn_x_collection_last_modified before
    insert or update on halodb.gmdn_x_collection
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gmdn_x_collection_last_modified enable;


-- sqlcl_snapshot {"hash":"d238d7da60420eb6cfa18c90014bf6c0ad57d1d1","type":"TRIGGER","name":"TRG_GMDN_X_COLLECTION_LAST_MODIFIED","schemaName":"HALODB","sxml":""}