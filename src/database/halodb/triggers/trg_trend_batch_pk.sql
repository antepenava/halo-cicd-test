create or replace editionable trigger halodb.trg_trend_batch_pk before
    insert on halodb.trend_batch
    for each row
begin
    if :new.trend_batch_id is null then
        :new.trend_batch_id := halo.seq_trend_batch_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_trend_batch_pk enable;


-- sqlcl_snapshot {"hash":"e44871cbec554e48b9bcacae8c8071095118d232","type":"TRIGGER","name":"TRG_TREND_BATCH_PK","schemaName":"HALODB","sxml":""}