-- liquibase formatted sql
-- changeset HALODB:1764329780224 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_e_x_references_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_e_x_references_last_modified.sql:null:6fbdb6a6546e317eb10356c6723305efb92fcee3:create

create or replace editionable trigger halodb.trg_gom_e2br3_e_x_references_last_modified before
    insert or update on halodb.gom_e2br3_e_x_references
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_e_x_references_last_modified enable;

