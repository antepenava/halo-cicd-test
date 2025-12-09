create or replace editionable trigger halodb.trg_gom_event_listedness_last_modified before
    insert or update on halodb.gom_event_listedness
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_event_listedness_last_modified enable;


-- sqlcl_snapshot {"hash":"0ce0839821887d7b6aa41e94e321b5cd611388ec","type":"TRIGGER","name":"TRG_GOM_EVENT_LISTEDNESS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}