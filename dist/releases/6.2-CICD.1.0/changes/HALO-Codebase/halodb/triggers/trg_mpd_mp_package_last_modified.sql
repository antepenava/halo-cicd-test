-- liquibase formatted sql
-- changeset HALODB:1764329869716 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_package_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_package_last_modified.sql:null:6913e23cefc5cc888516cab746f5591c7ab205f2:create

create or replace editionable trigger halodb.trg_mpd_mp_package_last_modified before
    insert or update on halodb.mpd_mp_package
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_package_last_modified enable;

