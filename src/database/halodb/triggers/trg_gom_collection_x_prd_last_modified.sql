create or replace editionable trigger halodb.trg_gom_collection_x_prd_last_modified before
    insert or update on halodb.gom_collection_x_prd
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_collection_x_prd_last_modified enable;


-- sqlcl_snapshot {"hash":"c3fe756e664bd5aefb4b6e78bd70bc4ef7fc6b2f","type":"TRIGGER","name":"TRG_GOM_COLLECTION_X_PRD_LAST_MODIFIED","schemaName":"HALODB","sxml":""}