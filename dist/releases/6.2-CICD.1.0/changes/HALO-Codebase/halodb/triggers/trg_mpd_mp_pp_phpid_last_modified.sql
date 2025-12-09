-- liquibase formatted sql
-- changeset HALODB:1764329872074 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_pp_phpid_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_pp_phpid_last_modified.sql:null:90895d810a29a5653b8200f38c69c2440345e6f7:create

create or replace editionable trigger halodb.trg_mpd_mp_pp_phpid_last_modified before
    insert or update on halodb.mpd_mp_pp_phpid
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_pp_phpid_last_modified enable;

