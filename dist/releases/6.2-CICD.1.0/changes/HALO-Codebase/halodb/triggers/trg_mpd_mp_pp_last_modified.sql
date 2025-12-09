-- liquibase formatted sql
-- changeset HALODB:1764329871903 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_pp_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_pp_last_modified.sql:null:b5e00cb8532c1e85e32913ab9c4b378b567bd487:create

create or replace editionable trigger halodb.trg_mpd_mp_pp_last_modified before
    insert or update on halodb.mpd_mp_pp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_pp_last_modified disable;

