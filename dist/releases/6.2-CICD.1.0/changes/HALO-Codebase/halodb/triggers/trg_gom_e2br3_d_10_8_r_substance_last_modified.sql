-- liquibase formatted sql
-- changeset HALODB:1764329766206 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_d_10_8_r_substance_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_d_10_8_r_substance_last_modified.sql:null:f6a5a55954ec9d120ce8ec912614a21780e41eb0:create

create or replace editionable trigger halodb.trg_gom_e2br3_d_10_8_r_substance_last_modified before
    insert or update on halodb.gom_e2br3_d_10_8_r_substance
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_10_8_r_substance_last_modified enable;

