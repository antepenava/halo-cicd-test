-- liquibase formatted sql
-- changeset HALODB:1764329876071 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_st_pharm_form_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_st_pharm_form_last_modified.sql:null:e0169c2bee2d1121608f2a4b622ec25dab8fd155:create

create or replace editionable trigger halodb.trg_mpd_st_pharm_form_last_modified before
    insert or update on halodb.mpd_st_pharm_form
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_st_pharm_form_last_modified disable;

