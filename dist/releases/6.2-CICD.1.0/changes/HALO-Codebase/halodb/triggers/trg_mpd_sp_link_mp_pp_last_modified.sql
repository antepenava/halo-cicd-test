-- liquibase formatted sql
-- changeset HALODB:1764329875228 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_sp_link_mp_pp_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_sp_link_mp_pp_last_modified.sql:null:bd455c187fe3b24fa36ba0e68f7719ef567c5acd:create

create or replace editionable trigger halodb.trg_mpd_sp_link_mp_pp_last_modified before
    insert or update on halodb.mpd_sp_link_mp_pp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_sp_link_mp_pp_last_modified enable;

