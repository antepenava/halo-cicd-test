create or replace editionable trigger halodb.trg_gom_user_other_organizations_last_modified before
    insert or update on halodb.gom_user_other_organizations
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_user_other_organizations_last_modified enable;


-- sqlcl_snapshot {"hash":"ae8ea2ca0efa1877dbd135f3f1947f435f1b0732","type":"TRIGGER","name":"TRG_GOM_USER_OTHER_ORGANIZATIONS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}