create or replace editionable trigger halodb.trg_gom_usergroups_update_special before
    insert or update on halodb.gom_usergroups
    for each row
begin
    :new.usergroup_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_usergroups_update_special enable;


-- sqlcl_snapshot {"hash":"15e684ef10a2f23bbd75f411e4915bdd5c28a334","type":"TRIGGER","name":"TRG_GOM_USERGROUPS_UPDATE_SPECIAL","schemaName":"HALODB","sxml":""}