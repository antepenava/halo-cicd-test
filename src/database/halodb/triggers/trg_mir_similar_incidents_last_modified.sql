create or replace editionable trigger halodb.trg_mir_similar_incidents_last_modified before
    insert or update on halodb.mir_similar_incidents
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_similar_incidents_last_modified enable;


-- sqlcl_snapshot {"hash":"0cf7030279b675e50ea52c0623562a80bb51a0b9","type":"TRIGGER","name":"TRG_MIR_SIMILAR_INCIDENTS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}