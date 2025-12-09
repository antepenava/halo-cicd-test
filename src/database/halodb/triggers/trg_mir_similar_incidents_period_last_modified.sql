create or replace editionable trigger halodb.trg_mir_similar_incidents_period_last_modified before
    insert or update on halodb.mir_similar_incidents_period
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_similar_incidents_period_last_modified enable;


-- sqlcl_snapshot {"hash":"b7b42fa7de13e7b5077c44f4b5642a9e72f278fd","type":"TRIGGER","name":"TRG_MIR_SIMILAR_INCIDENTS_PERIOD_LAST_MODIFIED","schemaName":"HALODB","sxml":""}