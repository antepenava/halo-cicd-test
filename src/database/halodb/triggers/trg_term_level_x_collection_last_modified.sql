create or replace editionable trigger halodb.trg_term_level_x_collection_last_modified before
    insert or update on halodb.term_level_x_collection
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_term_level_x_collection_last_modified enable;


-- sqlcl_snapshot {"hash":"76dfd9f6769515e902592e2899983df797165648","type":"TRIGGER","name":"TRG_TERM_LEVEL_X_COLLECTION_LAST_MODIFIED","schemaName":"HALODB","sxml":""}