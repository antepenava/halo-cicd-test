create or replace editionable trigger halodb.trg_gom_usergroups_last_modified before
    insert or update on halodb.gom_usergroups
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_usergroups_last_modified enable;


-- sqlcl_snapshot {"hash":"ced9ef4d08175706526d1b42205680af6a46bf00","type":"TRIGGER","name":"TRG_GOM_USERGROUPS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}