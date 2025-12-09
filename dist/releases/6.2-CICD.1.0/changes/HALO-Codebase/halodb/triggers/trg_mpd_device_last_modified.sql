-- liquibase formatted sql
-- changeset HALODB:1764329862072 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_device_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_device_last_modified.sql:null:2e2c3ddb9dd4a044a22275fe61947825eca28372:create

create or replace editionable trigger halodb.trg_mpd_device_last_modified before
    insert or update on halodb.mpd_device
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_device_last_modified enable;

