-- liquibase formatted sql
-- changeset HALODB:1764329875064 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_sp_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_sp_last_modified.sql:null:12eab4883da38a50f994affa01293d44126b0970:create

create or replace editionable trigger halodb.trg_mpd_sp_last_modified before
    insert or update on halodb.mpd_sp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_sp_last_modified enable;

