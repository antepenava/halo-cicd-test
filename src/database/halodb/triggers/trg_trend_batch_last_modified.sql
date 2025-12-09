create or replace editionable trigger halodb.trg_trend_batch_last_modified before
    insert or update on halodb.trend_batch
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_trend_batch_last_modified enable;


-- sqlcl_snapshot {"hash":"09ac757e6b2284020e1116d812c3896d5504e679","type":"TRIGGER","name":"TRG_TREND_BATCH_LAST_MODIFIED","schemaName":"HALODB","sxml":""}