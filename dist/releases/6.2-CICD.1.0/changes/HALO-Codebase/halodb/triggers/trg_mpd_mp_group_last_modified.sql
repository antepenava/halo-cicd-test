-- liquibase formatted sql
-- changeset HALODB:1764329865547 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_group_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_group_last_modified.sql:null:d49d73f451fd678f2e4426399927cd5f5e857e40:create

create or replace editionable trigger halodb.trg_mpd_mp_group_last_modified before
    insert or update on halodb.mpd_mp_group
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_group_last_modified disable;

