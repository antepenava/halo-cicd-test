create or replace editionable trigger halodb.trg_meddra_x_collection_last_modified before
    insert or update on halodb.meddra_x_collection
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_x_collection_last_modified enable;


-- sqlcl_snapshot {"hash":"e46a7fcb5cf5532c75142af8ae0890abc368b115","type":"TRIGGER","name":"TRG_MEDDRA_X_COLLECTION_LAST_MODIFIED","schemaName":"HALODB","sxml":""}