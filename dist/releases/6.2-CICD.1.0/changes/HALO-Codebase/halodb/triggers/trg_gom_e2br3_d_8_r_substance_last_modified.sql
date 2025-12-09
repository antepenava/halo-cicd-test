-- liquibase formatted sql
-- changeset HALODB:1764329771884 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_d_8_r_substance_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_d_8_r_substance_last_modified.sql:null:33e7d4e437e52549e1cd580645c0d930641a0987:create

create or replace editionable trigger halodb.trg_gom_e2br3_d_8_r_substance_last_modified before
    insert or update on halodb.gom_e2br3_d_8_r_substance
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_8_r_substance_last_modified enable;

