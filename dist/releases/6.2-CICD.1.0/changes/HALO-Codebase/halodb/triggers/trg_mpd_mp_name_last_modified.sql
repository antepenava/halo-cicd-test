-- liquibase formatted sql
-- changeset HALODB:1764329868989 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_name_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_name_last_modified.sql:null:47536ba44fb3d256501e3b3530d0291095a419d1:create

create or replace editionable trigger halodb.trg_mpd_mp_name_last_modified before
    insert or update on halodb.mpd_mp_name
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_name_last_modified disable;

