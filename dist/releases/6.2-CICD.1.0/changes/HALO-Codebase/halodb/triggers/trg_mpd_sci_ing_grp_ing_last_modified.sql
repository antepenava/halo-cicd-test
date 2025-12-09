-- liquibase formatted sql
-- changeset HALODB:1764329874644 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_sci_ing_grp_ing_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_sci_ing_grp_ing_last_modified.sql:null:a85c1741c4d6a2b2fb2c897cd0a6e7ffe65fd5b0:create

create or replace editionable trigger halodb.trg_mpd_sci_ing_grp_ing_last_modified before
    insert or update on halodb.mpd_sci_ing_grp_ing
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_sci_ing_grp_ing_last_modified enable;

