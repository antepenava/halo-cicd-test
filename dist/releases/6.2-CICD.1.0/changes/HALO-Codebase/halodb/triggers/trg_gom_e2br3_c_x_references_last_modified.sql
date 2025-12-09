-- liquibase formatted sql
-- changeset HALODB:1764329762672 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_c_x_references_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_c_x_references_last_modified.sql:null:04d1c7bd1d83344a82dce9202ffc7c3cc7309e03:create

create or replace editionable trigger halodb.trg_gom_e2br3_c_x_references_last_modified before
    insert or update on halodb.gom_e2br3_c_x_references
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_c_x_references_last_modified enable;

