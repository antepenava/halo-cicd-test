-- liquibase formatted sql
-- changeset HALODB:1764329873113 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_pi_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_pi_last_modified.sql:null:9f38e624f75bd72a2ba0098960720e77843bad31:create

create or replace editionable trigger halodb.trg_mpd_pi_last_modified before
    insert or update on halodb.mpd_pi
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_pi_last_modified enable;

