create or replace editionable trigger halodb.trg_gom_usergroups_insert_special before
    insert on halodb.gom_usergroups
    for each row
begin
    :new.usergroup_createtime := current_date;
    :new.usergroup_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_usergroups_insert_special enable;


-- sqlcl_snapshot {"hash":"1bea24ce68582a800564fd1d4ab4c80b2c69da90","type":"TRIGGER","name":"TRG_GOM_USERGROUPS_INSERT_SPECIAL","schemaName":"HALODB","sxml":""}