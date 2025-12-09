-- liquibase formatted sql
-- changeset HALODB:1764329867979 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_license_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_license_last_modified.sql:null:e4abd3f00dc6cf26240e5ffe3c2eeeda97d2ec36:create

create or replace editionable trigger halodb.trg_mpd_mp_license_last_modified before
    insert or update on halodb.mpd_mp_license
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_license_last_modified disable;

