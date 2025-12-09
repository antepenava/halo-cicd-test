-- liquibase formatted sql
-- changeset HALODB:1764329814492 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rmd_x_risk_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rmd_x_risk_last_modified.sql:null:47a1737986ec2194eeab483c793730cdec15a08f:create

create or replace editionable trigger halodb.trg_gom_rmd_x_risk_last_modified before
    insert or update on halodb.gom_rmd_x_risk
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_rmd_x_risk_last_modified enable;

