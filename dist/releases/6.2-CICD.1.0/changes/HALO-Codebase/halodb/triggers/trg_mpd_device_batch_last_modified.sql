-- liquibase formatted sql
-- changeset HALODB:1764329861741 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_device_batch_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_device_batch_last_modified.sql:null:ea1ae61f2ba07b47d5e82a7ee50e9c9e14f3621d:create

create or replace editionable trigger halodb.trg_mpd_device_batch_last_modified before
    insert or update on halodb.mpd_device_batch
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_device_batch_last_modified enable;

