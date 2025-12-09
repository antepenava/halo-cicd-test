create or replace editionable trigger halodb.trg_meddra_to_icd_load_last_modified before
    insert or update on halodb.meddra_to_icd_load
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_to_icd_load_last_modified enable;


-- sqlcl_snapshot {"hash":"93b740b829e817d5cfa36cdce1bec720430b9485","type":"TRIGGER","name":"TRG_MEDDRA_TO_ICD_LOAD_LAST_MODIFIED","schemaName":"HALODB","sxml":""}