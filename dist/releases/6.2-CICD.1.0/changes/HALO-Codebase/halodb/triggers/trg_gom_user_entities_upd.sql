-- liquibase formatted sql
-- changeset HALODB:1764329822618 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_user_entities_upd.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_user_entities_upd.sql:null:72531927dfdc26990e5797cdc89ddead85b399a3:create

create or replace editionable trigger halodb.trg_gom_user_entities_upd before
    update on halodb.gom_user_entities
    for each row
begin
    :new.last_modified_date := current_date;
end;
/

alter trigger halodb.trg_gom_user_entities_upd enable;

