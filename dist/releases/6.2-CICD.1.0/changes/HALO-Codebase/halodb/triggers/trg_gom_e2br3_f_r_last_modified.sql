-- liquibase formatted sql
-- changeset HALODB:1764329781145 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_f_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_f_r_last_modified.sql:null:e4f99418ef6219caac8f433f895fa15001bfffdf:create

create or replace editionable trigger halodb.trg_gom_e2br3_f_r_last_modified before
    insert or update on halodb.gom_e2br3_f_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_f_r_last_modified enable;

