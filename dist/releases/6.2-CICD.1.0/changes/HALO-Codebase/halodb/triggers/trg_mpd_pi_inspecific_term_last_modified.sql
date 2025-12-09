-- liquibase formatted sql
-- changeset HALODB:1764329873033 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_pi_inspecific_term_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_pi_inspecific_term_last_modified.sql:null:ca1024c9233aeebcdbc0553240d605916262e03b:create

create or replace editionable trigger halodb.trg_mpd_pi_inspecific_term_last_modified before
    insert or update on halodb.mpd_pi_inspecific_term
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_pi_inspecific_term_last_modified enable;

