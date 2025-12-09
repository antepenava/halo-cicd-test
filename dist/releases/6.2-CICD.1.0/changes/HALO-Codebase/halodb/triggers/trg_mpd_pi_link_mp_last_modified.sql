-- liquibase formatted sql
-- changeset HALODB:1764329873497 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_pi_link_mp_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_pi_link_mp_last_modified.sql:null:28ed4ae7be2079224b7cb0e82792d36872ef659a:create

create or replace editionable trigger halodb.trg_mpd_pi_link_mp_last_modified before
    insert or update on halodb.mpd_pi_link_mp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_pi_link_mp_last_modified enable;

