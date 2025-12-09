-- liquibase formatted sql
-- changeset HALODB:1764329755720 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_c_4_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_c_4_r_last_modified.sql:null:23aa57a95d6035c5a81d923704be4f530af58023:create

create or replace editionable trigger halodb.trg_gom_e2br3_c_4_r_last_modified before
    insert or update on halodb.gom_e2br3_c_4_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_c_4_r_last_modified enable;

