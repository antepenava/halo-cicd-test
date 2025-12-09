-- liquibase formatted sql
-- changeset HALODB:1764329739575 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_agreements_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_agreements_last_modified.sql:null:0f245aa07788fa9f6427a3148ddefe71249e2e63:create

create or replace editionable trigger halodb.trg_gom_agreements_last_modified before
    insert or update on halodb.gom_agreements
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_agreements_last_modified enable;

