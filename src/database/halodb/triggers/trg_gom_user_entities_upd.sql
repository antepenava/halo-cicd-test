create or replace editionable trigger halodb.trg_gom_user_entities_upd before
    update on halodb.gom_user_entities
    for each row
begin
    :new.last_modified_date := current_date;
end;
/

alter trigger halodb.trg_gom_user_entities_upd enable;


-- sqlcl_snapshot {"hash":"5234338c266c55684cb01f8b34c2b84b23e1bddb","type":"TRIGGER","name":"TRG_GOM_USER_ENTITIES_UPD","schemaName":"HALODB","sxml":""}