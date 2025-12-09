-- liquibase formatted sql
-- changeset HALODB:1764329847056 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_incident_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_incident_last_modified.sql:null:cd2d1faf26c86658edb3e7f94645b0cee6798cbf:create

create or replace editionable trigger halodb.trg_mir_incident_last_modified before
    insert or update on halodb.mir_incident
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_incident_last_modified enable;

