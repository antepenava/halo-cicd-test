-- liquibase formatted sql
-- changeset HALODB:1764329776991 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_d_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_d_last_modified.sql:null:8553f2fff8173a2c8edc5a50756f6de8173759f9:create

create or replace editionable trigger halodb.trg_gom_e2br3_d_last_modified before
    insert or update on halodb.gom_e2br3_d
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_last_modified enable;

