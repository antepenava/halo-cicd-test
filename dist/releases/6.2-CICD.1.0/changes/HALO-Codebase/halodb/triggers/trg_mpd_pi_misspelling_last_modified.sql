-- liquibase formatted sql
-- changeset HALODB:1764329873671 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_pi_misspelling_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_pi_misspelling_last_modified.sql:null:5baa656ddbf5a1d2739c10cb0085558e8e995c67:create

create or replace editionable trigger halodb.trg_mpd_pi_misspelling_last_modified before
    insert or update on halodb.mpd_pi_misspelling
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_pi_misspelling_last_modified enable;

