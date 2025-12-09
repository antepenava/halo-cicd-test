-- liquibase formatted sql
-- changeset HALODB:1764329806652 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_orgentities_update_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_orgentities_update_special.sql:null:3a372d4af13e023976f8f1f78dab56fe18a32445:create

create or replace editionable trigger halodb.trg_gom_orgentities_update_special before
    update on halodb.gom_orgentities
    for each row
begin
    :new.orgentities_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_orgentities_update_special enable;

