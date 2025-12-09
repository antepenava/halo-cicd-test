create or replace editionable trigger halodb.trg_gom_data_load_templates_last_modified before
    insert or update on halodb.gom_data_load_templates
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_data_load_templates_last_modified enable;


-- sqlcl_snapshot {"hash":"82ebf95becc37d7d5048e071f3dde98484859a87","type":"TRIGGER","name":"TRG_GOM_DATA_LOAD_TEMPLATES_LAST_MODIFIED","schemaName":"HALODB","sxml":""}