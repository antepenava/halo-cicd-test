-- liquibase formatted sql
-- changeset HALODB:1764329755249 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_c_2_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_c_2_r_last_modified.sql:null:262e9452d6cf5f498ab4b8ad120f47e12c5f2c35:create

create or replace editionable trigger halodb.trg_gom_e2br3_c_2_r_last_modified before
    insert or update on halodb.gom_e2br3_c_2_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_c_2_r_last_modified enable;

