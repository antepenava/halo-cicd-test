-- liquibase formatted sql
-- changeset HALODB:1764329862756 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_atc_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_atc_last_modified.sql:null:cf7302a3f5fb0799911a8185fbaf6a8d26bb4b2a:create

create or replace editionable trigger halodb.trg_mpd_mp_atc_last_modified before
    insert or update on halodb.mpd_mp_atc
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_atc_last_modified disable;

