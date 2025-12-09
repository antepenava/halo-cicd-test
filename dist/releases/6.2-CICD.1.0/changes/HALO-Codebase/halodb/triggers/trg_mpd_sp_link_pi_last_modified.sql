-- liquibase formatted sql
-- changeset HALODB:1764329875406 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_sp_link_pi_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_sp_link_pi_last_modified.sql:null:dafc3a66cedccae4bc490234fc44fdb26eea6dd8:create

create or replace editionable trigger halodb.trg_mpd_sp_link_pi_last_modified before
    insert or update on halodb.mpd_sp_link_pi
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_sp_link_pi_last_modified enable;

