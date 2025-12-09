-- liquibase formatted sql
-- changeset HALODB:1764329872419 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_pp_roa_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_pp_roa_last_modified.sql:null:489d2c9a1fe50de17ba711d89fd2836193de3e5b:create

create or replace editionable trigger halodb.trg_mpd_mp_pp_roa_last_modified before
    insert or update on halodb.mpd_mp_pp_roa
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_pp_roa_last_modified enable;

