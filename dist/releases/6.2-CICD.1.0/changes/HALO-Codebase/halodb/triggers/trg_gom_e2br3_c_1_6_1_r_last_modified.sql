-- liquibase formatted sql
-- changeset HALODB:1764329751781 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_c_1_6_1_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_c_1_6_1_r_last_modified.sql:null:98af077aa92b3ba48d2da8004a3b509db024be3a:create

create or replace editionable trigger halodb.trg_gom_e2br3_c_1_6_1_r_last_modified before
    insert or update on halodb.gom_e2br3_c_1_6_1_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_c_1_6_1_r_last_modified enable;

