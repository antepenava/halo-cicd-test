create or replace editionable trigger halodb.trg_mir_initial_reporter_info_last_modified before
    insert or update on halodb.mir_initial_reporter_info
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_initial_reporter_info_last_modified enable;


-- sqlcl_snapshot {"hash":"3aa33c76b97bf87a71a858d0fc415638574f6d37","type":"TRIGGER","name":"TRG_MIR_INITIAL_REPORTER_INFO_LAST_MODIFIED","schemaName":"HALODB","sxml":""}