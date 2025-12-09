-- liquibase formatted sql
-- changeset HALODB:1764329865796 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_ind_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_ind_last_modified.sql:null:01e3ad66fdcde1d69740d63097d965133fd8f689:create

create or replace editionable trigger halodb.trg_mpd_mp_ind_last_modified before
    insert or update on halodb.mpd_mp_ind
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_ind_last_modified enable;

