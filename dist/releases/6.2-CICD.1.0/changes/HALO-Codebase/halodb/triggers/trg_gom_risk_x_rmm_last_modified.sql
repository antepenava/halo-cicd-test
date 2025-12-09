-- liquibase formatted sql
-- changeset HALODB:1764329814049 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_risk_x_rmm_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_risk_x_rmm_last_modified.sql:null:833857a200ab088b7f335c7e561ff022f111333e:create

create or replace editionable trigger halodb.trg_gom_risk_x_rmm_last_modified before
    insert or update on halodb.gom_risk_x_rmm
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_risk_x_rmm_last_modified enable;

