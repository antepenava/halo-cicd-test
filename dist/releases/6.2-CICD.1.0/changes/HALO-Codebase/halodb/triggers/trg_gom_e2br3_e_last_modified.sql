-- liquibase formatted sql
-- changeset HALODB:1764329779407 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_e_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_e_last_modified.sql:null:76eab9c210e514b43b995b99b300cb886d9e3e69:create

create or replace editionable trigger halodb.trg_gom_e2br3_e_last_modified before
    insert or update on halodb.gom_e2br3_e
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_e_last_modified enable;

