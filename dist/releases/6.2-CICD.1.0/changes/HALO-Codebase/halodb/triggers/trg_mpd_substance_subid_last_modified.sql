-- liquibase formatted sql
-- changeset HALODB:1764329877703 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_substance_subid_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_substance_subid_last_modified.sql:null:01726d7d1a5f3c4f134552aec01d1e7f611c0aae:create

create or replace editionable trigger halodb.trg_mpd_substance_subid_last_modified before
    insert or update on halodb.mpd_substance_subid
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_substance_subid_last_modified disable;

