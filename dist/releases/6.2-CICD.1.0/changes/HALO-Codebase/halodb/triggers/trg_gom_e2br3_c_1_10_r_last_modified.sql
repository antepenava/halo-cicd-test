-- liquibase formatted sql
-- changeset HALODB:1764329751309 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_c_1_10_r_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_c_1_10_r_last_modified.sql:null:bf441cd8e33af94b2c1a0f7faf5c874a78635199:create

create or replace editionable trigger halodb.trg_gom_e2br3_c_1_10_r_last_modified before
    insert or update on halodb.gom_e2br3_c_1_10_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_c_1_10_r_last_modified enable;

