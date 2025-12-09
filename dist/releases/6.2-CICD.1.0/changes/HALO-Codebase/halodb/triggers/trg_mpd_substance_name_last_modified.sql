-- liquibase formatted sql
-- changeset HALODB:1764329877404 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_substance_name_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_substance_name_last_modified.sql:null:1f3416ad0dbc2763250fcd1859e58083bf2e04f6:create

create or replace editionable trigger halodb.trg_mpd_substance_name_last_modified before
    insert or update on halodb.mpd_substance_name
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_substance_name_last_modified disable;

