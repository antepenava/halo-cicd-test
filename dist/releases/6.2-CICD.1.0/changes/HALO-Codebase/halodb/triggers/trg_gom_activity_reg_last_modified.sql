-- liquibase formatted sql
-- changeset HALODB:1764329737303 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_activity_reg_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_activity_reg_last_modified.sql:null:92e7d72ae72662a40103a76e8ca07879cb526645:create

create or replace editionable trigger halodb.trg_gom_activity_reg_last_modified before
    insert or update on halodb.gom_activity_reg
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_activity_reg_last_modified enable;

