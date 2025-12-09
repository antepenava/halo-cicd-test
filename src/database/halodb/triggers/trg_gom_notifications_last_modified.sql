create or replace editionable trigger halodb.trg_gom_notifications_last_modified before
    insert or update on halodb.gom_notifications
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_notifications_last_modified enable;


-- sqlcl_snapshot {"hash":"078e1e71aa0550e5b012ec1f2676bab2b22c400b","type":"TRIGGER","name":"TRG_GOM_NOTIFICATIONS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}