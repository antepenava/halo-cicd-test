create or replace editionable trigger halodb.trg_meddra_low_level_term_last_modified before
    insert or update on halodb.meddra_low_level_term
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_low_level_term_last_modified enable;


-- sqlcl_snapshot {"hash":"ab08f6f69ef47bc353491b32157894c18e660201","type":"TRIGGER","name":"TRG_MEDDRA_LOW_LEVEL_TERM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}