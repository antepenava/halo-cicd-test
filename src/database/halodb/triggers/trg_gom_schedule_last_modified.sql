create or replace editionable trigger halodb.trg_gom_schedule_last_modified before
    insert or update on halodb.gom_schedule
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_schedule_last_modified enable;


-- sqlcl_snapshot {"hash":"3c6c8c23dd26017da0faadf8a6307d39945cb340","type":"TRIGGER","name":"TRG_GOM_SCHEDULE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}