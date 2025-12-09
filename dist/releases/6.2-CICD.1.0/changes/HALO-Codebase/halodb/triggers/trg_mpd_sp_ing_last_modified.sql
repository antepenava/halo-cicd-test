-- liquibase formatted sql
-- changeset HALODB:1764329874983 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_sp_ing_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_sp_ing_last_modified.sql:null:e26c5aef4e7772e78dbb4173032a8f52f2e8e146:create

create or replace editionable trigger halodb.trg_mpd_sp_ing_last_modified before
    insert or update on halodb.mpd_sp_ing
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_sp_ing_last_modified enable;

