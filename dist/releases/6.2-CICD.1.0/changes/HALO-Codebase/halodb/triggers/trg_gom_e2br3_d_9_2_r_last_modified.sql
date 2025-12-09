-- liquibase formatted sql
-- changeset HALODB:1764329772783 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_d_9_2_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_d_9_2_r_last_modified.sql:null:c2c6142ae08f9dddc62bf41ae2831f6c537947dd:create

create or replace editionable trigger halodb.trg_gom_e2br3_d_9_2_r_last_modified before
    insert or update on halodb.gom_e2br3_d_9_2_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_9_2_r_last_modified enable;

