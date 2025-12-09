create or replace editionable trigger halodb.trg_gom_user_in_groups_insert_special before
    insert on halodb.gom_users_in_groups
    for each row
begin
    :new.users_in_groups_user_id := upper(:new.users_in_groups_user_id);
end;
/

alter trigger halodb.trg_gom_user_in_groups_insert_special enable;


-- sqlcl_snapshot {"hash":"7176a6f7ea5d4332d9329786175fb2c538ea0841","type":"TRIGGER","name":"TRG_GOM_USER_IN_GROUPS_INSERT_SPECIAL","schemaName":"HALODB","sxml":""}