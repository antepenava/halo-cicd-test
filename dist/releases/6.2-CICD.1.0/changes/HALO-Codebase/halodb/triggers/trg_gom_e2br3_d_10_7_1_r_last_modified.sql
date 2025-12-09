-- liquibase formatted sql
-- changeset HALODB:1764329763498 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_d_10_7_1_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_d_10_7_1_r_last_modified.sql:null:2ad92571ae6adbe01a8d311f45d7812cc364df5d:create

create or replace editionable trigger halodb.trg_gom_e2br3_d_10_7_1_r_last_modified before
    insert or update on halodb.gom_e2br3_d_10_7_1_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_10_7_1_r_last_modified enable;

