create or replace editionable trigger halodb.trg_gom_users_last_modified before
    insert or update on halodb.gom_users
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_users_last_modified enable;


-- sqlcl_snapshot {"hash":"c22b92ed8940786bc17c86802fbf0540c50d6650","type":"TRIGGER","name":"TRG_GOM_USERS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}