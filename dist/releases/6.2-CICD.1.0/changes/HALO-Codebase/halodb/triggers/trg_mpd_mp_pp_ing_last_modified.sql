-- liquibase formatted sql
-- changeset HALODB:1764329871826 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_pp_ing_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_pp_ing_last_modified.sql:null:578c1ed79bc8877510d9a7998fd4dd027766731f:create

create or replace editionable trigger halodb.trg_mpd_mp_pp_ing_last_modified before
    insert or update on halodb.mpd_mp_pp_ing
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_pp_ing_last_modified disable;

