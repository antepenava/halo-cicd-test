create or replace editionable trigger halodb.trg_gom_user_entities_ins before
    insert on halodb.gom_user_entities
    for each row
begin
    :new.created_date := current_date;
    :new.last_modified_date := current_date;
end;
/

alter trigger halodb.trg_gom_user_entities_ins enable;


-- sqlcl_snapshot {"hash":"1ae300c939f82c6d816aca8f2ba3ab14f8289332","type":"TRIGGER","name":"TRG_GOM_USER_ENTITIES_INS","schemaName":"HALODB","sxml":""}