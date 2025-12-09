-- liquibase formatted sql
-- changeset HALODB:1764329737642 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_agreement_x_org_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_agreement_x_org_last_modified.sql:null:79f3fdf6bcb7768aad9ad4c7b7639393ca27634d:create

create or replace editionable trigger halodb.trg_gom_agreement_x_org_last_modified before
    insert or update on halodb.gom_agreement_x_org
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_agreement_x_org_last_modified enable;

