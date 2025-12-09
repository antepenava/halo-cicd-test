-- liquibase formatted sql
-- changeset HALODB:1764329802118 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_event_listedness_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_event_listedness_last_modified.sql:null:99a027b157e7db7cbfac8cabd5319e0fcb27bd3e:create

create or replace editionable trigger halodb.trg_gom_event_listedness_last_modified before
    insert or update on halodb.gom_event_listedness
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_event_listedness_last_modified enable;

