create or replace editionable trigger halodb.trg_gom_dev_similar_incidents_last_modified before
    insert or update on halodb.gom_dev_similar_incidents
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_dev_similar_incidents_last_modified enable;


-- sqlcl_snapshot {"hash":"12aa7ab1c252128fa81a08363cdc405a62c9e7c9","type":"TRIGGER","name":"TRG_GOM_DEV_SIMILAR_INCIDENTS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}