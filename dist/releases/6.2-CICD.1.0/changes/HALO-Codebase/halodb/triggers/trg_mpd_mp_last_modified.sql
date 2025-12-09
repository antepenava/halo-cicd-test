-- liquibase formatted sql
-- changeset HALODB:1764329865939 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_last_modified.sql:null:582bf8387459d16149869194c46c38b684081d42:create

create or replace editionable trigger halodb.trg_mpd_mp_last_modified before
    insert or update on halodb.mpd_mp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_last_modified disable;

