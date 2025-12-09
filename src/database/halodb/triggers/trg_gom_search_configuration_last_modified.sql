create or replace editionable trigger halodb.trg_gom_search_configuration_last_modified before
    insert or update on halodb.gom_search_configuration
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_search_configuration_last_modified enable;


-- sqlcl_snapshot {"hash":"60863a555d13bd78e0b523fae35f470ff20d7a4d","type":"TRIGGER","name":"TRG_GOM_SEARCH_CONFIGURATION_LAST_MODIFIED","schemaName":"HALODB","sxml":""}