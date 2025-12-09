-- liquibase formatted sql
-- changeset HALODB:1764329875902 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_st_mfl_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_st_mfl_last_modified.sql:null:089218f455dd011691128f926be36d6b16c8beea:create

create or replace editionable trigger halodb.trg_mpd_st_mfl_last_modified before
    insert or update on halodb.mpd_st_mfl
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_st_mfl_last_modified enable;

