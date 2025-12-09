-- liquibase formatted sql
-- changeset HALODB:1764329876315 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_st_source_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_st_source_last_modified.sql:null:6b53781a2662b0ccad88b7cf1c8a909f5878dd98:create

create or replace editionable trigger halodb.trg_mpd_st_source_last_modified before
    insert or update on halodb.mpd_st_source
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_st_source_last_modified disable;

