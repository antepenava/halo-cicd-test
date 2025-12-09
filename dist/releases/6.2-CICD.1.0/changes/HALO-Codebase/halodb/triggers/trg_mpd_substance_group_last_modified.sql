-- liquibase formatted sql
-- changeset HALODB:1764329876924 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_substance_group_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_substance_group_last_modified.sql:null:a375973b178d8a3d72bb7e8cfcba8950fcc059fe:create

create or replace editionable trigger halodb.trg_mpd_substance_group_last_modified before
    insert or update on halodb.mpd_substance_group
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_substance_group_last_modified disable;

