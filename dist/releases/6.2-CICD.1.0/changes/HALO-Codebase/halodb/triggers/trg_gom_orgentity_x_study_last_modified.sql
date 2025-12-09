-- liquibase formatted sql
-- changeset HALODB:1764329807275 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_orgentity_x_study_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_orgentity_x_study_last_modified.sql:null:d62cdc3beacc81b067d670ddb55586b2182a0264:create

create or replace editionable trigger halodb.trg_gom_orgentity_x_study_last_modified before
    insert or update on halodb.gom_orgentity_x_study
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_orgentity_x_study_last_modified enable;

