-- liquibase formatted sql
-- changeset HALODB:1764329746750 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_dev_si_period_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_dev_si_period_last_modified.sql:null:d4c627ab722cbbde7545181b3b8f97ff7c3a7919:create

create or replace editionable trigger halodb.trg_gom_dev_si_period_last_modified before
    update on halodb.gom_dev_si_period
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_dev_si_period_last_modified enable;

