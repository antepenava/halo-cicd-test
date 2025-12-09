-- liquibase formatted sql
-- changeset HALODB:1764329877548 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_substance_name_misspelling_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_substance_name_misspelling_last_modified.sql:null:5db745e52fc6bd6c5aa0c09e38d6012d39297177:create

create or replace editionable trigger halodb.trg_mpd_substance_name_misspelling_last_modified before
    insert or update on halodb.mpd_substance_name_misspelling
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_substance_name_misspelling_last_modified enable;

