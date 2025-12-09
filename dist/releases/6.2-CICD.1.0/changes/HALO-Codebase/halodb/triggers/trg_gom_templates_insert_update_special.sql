-- liquibase formatted sql
-- changeset HALODB:1764329821761 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_templates_insert_update_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_templates_insert_update_special.sql:null:bbafc8d280cbbb289824cddf0180e26e44447be6:create

create or replace editionable trigger halodb.trg_gom_templates_insert_update_special before
    insert or update on halodb.gom_templates
    for each row
begin
    :new.modified := current_timestamp;
    :new.modified_by := v('APP_USER');
end;
/

alter trigger halodb.trg_gom_templates_insert_update_special enable;

