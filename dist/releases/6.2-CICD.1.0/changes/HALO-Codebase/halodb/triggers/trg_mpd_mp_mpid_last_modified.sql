-- liquibase formatted sql
-- changeset HALODB:1764329868497 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_mpid_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_mpid_last_modified.sql:null:4197b48867fef22ba0e6ab2d0e6a954241b23dec:create

create or replace editionable trigger halodb.trg_mpd_mp_mpid_last_modified before
    insert or update on halodb.mpd_mp_mpid
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_mpid_last_modified disable;

