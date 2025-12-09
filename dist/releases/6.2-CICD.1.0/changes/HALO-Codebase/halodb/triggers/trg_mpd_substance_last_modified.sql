-- liquibase formatted sql
-- changeset HALODB:1764329877267 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_substance_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_substance_last_modified.sql:null:29d8a7de40a3e3bc117c4de64e211ff92f55f8f6:create

create or replace editionable trigger halodb.trg_mpd_substance_last_modified before
    insert or update on halodb.mpd_substance
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_substance_last_modified disable;

