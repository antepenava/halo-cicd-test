-- liquibase formatted sql
-- changeset HALODB:1764329762151 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_c_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_c_last_modified.sql:null:3f2160401fd97b4c080693b8f7b9ca2431881c11:create

create or replace editionable trigger halodb.trg_gom_e2br3_c_last_modified before
    insert or update on halodb.gom_e2br3_c
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_c_last_modified enable;

