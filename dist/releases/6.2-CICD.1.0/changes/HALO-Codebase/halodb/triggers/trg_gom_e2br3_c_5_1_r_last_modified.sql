-- liquibase formatted sql
-- changeset HALODB:1764329756207 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_c_5_1_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_c_5_1_r_last_modified.sql:null:8c8cce5ea7eaafed31800bc2241b7bcbc237aed4:create

create or replace editionable trigger halodb.trg_gom_e2br3_c_5_1_r_last_modified before
    insert or update on halodb.gom_e2br3_c_5_1_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_c_5_1_r_last_modified enable;

