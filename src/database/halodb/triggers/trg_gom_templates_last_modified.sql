create or replace editionable trigger halodb.trg_gom_templates_last_modified before
    insert or update on halodb.gom_templates
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_templates_last_modified enable;


-- sqlcl_snapshot {"hash":"5ad3d55a64134d424ae3b8b6c860090aaa29f19a","type":"TRIGGER","name":"TRG_GOM_TEMPLATES_LAST_MODIFIED","schemaName":"HALODB","sxml":""}