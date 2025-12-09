create or replace editionable trigger halodb.trg_mir_trend_last_modified before
    insert or update on halodb.mir_trend
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_trend_last_modified enable;


-- sqlcl_snapshot {"hash":"bcd2fca623cc5589b8a246179da419fa55074bb7","type":"TRIGGER","name":"TRG_MIR_TREND_LAST_MODIFIED","schemaName":"HALODB","sxml":""}