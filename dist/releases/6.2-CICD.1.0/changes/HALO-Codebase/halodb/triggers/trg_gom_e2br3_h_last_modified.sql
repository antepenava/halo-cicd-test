-- liquibase formatted sql
-- changeset HALODB:1764329800823 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_h_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_h_last_modified.sql:null:94328d17a6e63ed5a4cd6a09137b9cd216604c64:create

create or replace editionable trigger halodb.trg_gom_e2br3_h_last_modified before
    insert or update on halodb.gom_e2br3_h
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_h_last_modified enable;

