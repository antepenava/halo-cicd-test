create or replace editionable trigger halodb.trg_mir_reporter_details_last_modified before
    insert or update on halodb.mir_reporter_details
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_reporter_details_last_modified enable;


-- sqlcl_snapshot {"hash":"86c0c7ab68f6a020fc1e2bb76a4b8a42305b806d","type":"TRIGGER","name":"TRG_MIR_REPORTER_DETAILS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}