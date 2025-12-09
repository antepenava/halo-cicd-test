create or replace editionable trigger halodb.trg_meddra_synonym_last_modified before
    insert or update on halodb.meddra_synonym
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_synonym_last_modified enable;


-- sqlcl_snapshot {"hash":"a5f21fb7b636260053e0d78b306ac06481ee44a5","type":"TRIGGER","name":"TRG_MEDDRA_SYNONYM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}