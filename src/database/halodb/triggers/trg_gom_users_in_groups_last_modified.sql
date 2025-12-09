create or replace editionable trigger halodb.trg_gom_users_in_groups_last_modified before
    insert or update on halodb.gom_users_in_groups
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_users_in_groups_last_modified enable;


-- sqlcl_snapshot {"hash":"6a24e878b7a445065051ebcdc9c68f9e9a32cc00","type":"TRIGGER","name":"TRG_GOM_USERS_IN_GROUPS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}