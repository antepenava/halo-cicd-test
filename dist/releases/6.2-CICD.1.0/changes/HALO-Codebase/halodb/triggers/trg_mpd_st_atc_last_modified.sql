-- liquibase formatted sql
-- changeset HALODB:1764329875720 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_st_atc_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_st_atc_last_modified.sql:null:f0fc1cf1a0e8ace4749cc7854f637df320683cad:create

create or replace editionable trigger halodb.trg_mpd_st_atc_last_modified before
    insert or update on halodb.mpd_st_atc
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_st_atc_last_modified enable;

