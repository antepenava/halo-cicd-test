-- liquibase formatted sql
-- changeset HALODB:1764329873312 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_pi_link_device_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_pi_link_device_last_modified.sql:null:76435aaa8038f1a4118593697d7340bba3ef920e:create

create or replace editionable trigger halodb.trg_mpd_pi_link_device_last_modified before
    insert or update on halodb.mpd_pi_link_device
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_pi_link_device_last_modified enable;

