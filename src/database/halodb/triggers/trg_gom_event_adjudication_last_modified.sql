create or replace editionable trigger halodb.trg_gom_event_adjudication_last_modified before
    insert or update on halodb.gom_event_adjudication
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_event_adjudication_last_modified enable;


-- sqlcl_snapshot {"hash":"23773091cb91d8fdd9b89c707dca6b076b7dbe5e","type":"TRIGGER","name":"TRG_GOM_EVENT_ADJUDICATION_LAST_MODIFIED","schemaName":"HALODB","sxml":""}