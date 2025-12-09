-- liquibase formatted sql
-- changeset HALODB:1764329861995 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_device_devid_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_device_devid_last_modified.sql:null:9efafdcdf0b8427afd76757419bbe609e04baa49:create

create or replace editionable trigger halodb.trg_mpd_device_devid_last_modified before
    insert or update on halodb.mpd_device_devid
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_device_devid_last_modified enable;

