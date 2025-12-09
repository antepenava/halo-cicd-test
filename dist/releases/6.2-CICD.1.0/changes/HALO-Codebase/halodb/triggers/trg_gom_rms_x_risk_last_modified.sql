-- liquibase formatted sql
-- changeset HALODB:1764329816146 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rms_x_risk_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rms_x_risk_last_modified.sql:null:508730c1813f269345d95788584d5efb46fa5996:create

create or replace editionable trigger halodb.trg_gom_rms_x_risk_last_modified before
    insert or update on halodb.gom_rms_x_risk
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_rms_x_risk_last_modified enable;

