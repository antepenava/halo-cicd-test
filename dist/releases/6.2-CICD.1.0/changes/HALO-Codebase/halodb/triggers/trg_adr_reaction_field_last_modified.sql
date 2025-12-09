-- liquibase formatted sql
-- changeset HALODB:1764329735626 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_adr_reaction_field_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_adr_reaction_field_last_modified.sql:null:94cf0c966e72db01d4ad09ebe0bf418954940975:create

create or replace editionable trigger halodb.trg_adr_reaction_field_last_modified before
    insert or update on halodb.adr_reaction_field
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_adr_reaction_field_last_modified enable;

