-- liquibase formatted sql
-- changeset HALODB:1764329877204 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_substance_group_substance_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_substance_group_substance_last_modified.sql:null:cca45ed0da51394514651cc87ca8d7f06f64f0ff:create

create or replace editionable trigger halodb.trg_mpd_substance_group_substance_last_modified before
    insert or update on halodb.mpd_substance_group_substance
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_substance_group_substance_last_modified disable;

