create or replace editionable trigger halodb.trg_gom_templates_insert_update_special before
    insert or update on halodb.gom_templates
    for each row
begin
    :new.modified := current_timestamp;
    :new.modified_by := v('APP_USER');
end;
/

alter trigger halodb.trg_gom_templates_insert_update_special enable;


-- sqlcl_snapshot {"hash":"85bb66f292b25d4f54184ecd1ea428b0397c71cd","type":"TRIGGER","name":"TRG_GOM_TEMPLATES_INSERT_UPDATE_SPECIAL","schemaName":"HALODB","sxml":""}