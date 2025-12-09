create or replace editionable trigger halodb.trg_gom_user_update_special before
    insert or update on halodb.gom_users
    for each row
begin
    :new.user_lastchanged := current_date;
    :new.user_login_id := upper(:new.user_login_id);
end;
/

alter trigger halodb.trg_gom_user_update_special enable;


-- sqlcl_snapshot {"hash":"8a232c9e11d66e3d4810ed57f7310f67d875bf0d","type":"TRIGGER","name":"TRG_GOM_USER_UPDATE_SPECIAL","schemaName":"HALODB","sxml":""}