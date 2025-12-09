-- liquibase formatted sql
-- changeset HALODB:1764329862240 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_message_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_message_last_modified.sql:null:a203d8eee2eaf0c9f1822eb5baee74bfbfa2a873:create

create or replace editionable trigger halodb.trg_mpd_message_last_modified before
    insert or update on halodb.mpd_message
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_message_last_modified enable;

