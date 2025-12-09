create or replace editionable trigger halodb.trg_gmdn_collection_x_collection_last_modified before
    insert or update on halodb.gmdn_collection_x_collection
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gmdn_collection_x_collection_last_modified enable;


-- sqlcl_snapshot {"hash":"242c50298eebf24575ba97a68bf9b18ba59041f9","type":"TRIGGER","name":"TRG_GMDN_COLLECTION_X_COLLECTION_LAST_MODIFIED","schemaName":"HALODB","sxml":""}