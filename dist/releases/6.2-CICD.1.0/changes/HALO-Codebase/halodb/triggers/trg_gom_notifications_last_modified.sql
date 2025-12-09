-- liquibase formatted sql
-- changeset HALODB:1764329805667 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_notifications_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_notifications_last_modified.sql:null:6bc1fdbd32ceb9b385ea876c5c17295c62e60d93:create

create or replace editionable trigger halodb.trg_gom_notifications_last_modified before
    insert or update on halodb.gom_notifications
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_notifications_last_modified enable;

