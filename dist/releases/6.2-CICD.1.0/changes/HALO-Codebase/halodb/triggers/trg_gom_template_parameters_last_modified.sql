-- liquibase formatted sql
-- changeset HALODB:1764329821574 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_template_parameters_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_template_parameters_last_modified.sql:null:7ac97e90e0ad91ef7466d33d452c5ae1edd54c9d:create

create or replace editionable trigger halodb.trg_gom_template_parameters_last_modified before
    insert or update on halodb.gom_template_parameters
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_template_parameters_last_modified enable;

