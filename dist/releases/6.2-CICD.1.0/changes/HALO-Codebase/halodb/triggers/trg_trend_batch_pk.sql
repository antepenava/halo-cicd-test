-- liquibase formatted sql
-- changeset HALODB:1764329882965 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_trend_batch_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_trend_batch_pk.sql:null:be800f6a15d18ea3b0c9fd5745b6e9dcf11fd985:create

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

