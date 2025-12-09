-- liquibase formatted sql
-- changeset HALODB:1764329862402 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_message_result_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_message_result_last_modified.sql:null:491c1d632de7d489db55be6710fb1b8f5e1f41e6:create

create or replace editionable trigger halodb.trg_mpd_message_result_last_modified before
    insert or update on halodb.mpd_message_result
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_message_result_last_modified enable;

