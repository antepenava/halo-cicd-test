-- liquibase formatted sql
-- changeset HALODB:1764329874729 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_sci_ing_grp_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_sci_ing_grp_last_modified.sql:null:d5bb88d8453b95b9593de18163fe0e86d286720e:create

create or replace editionable trigger halodb.trg_mpd_sci_ing_grp_last_modified before
    insert or update on halodb.mpd_sci_ing_grp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_sci_ing_grp_last_modified enable;

