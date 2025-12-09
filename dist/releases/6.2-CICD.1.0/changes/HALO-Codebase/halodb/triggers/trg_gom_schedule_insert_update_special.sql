-- liquibase formatted sql
-- changeset HALODB:1764329819125 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_schedule_insert_update_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_schedule_insert_update_special.sql:null:febeb23b814cbceedb8daf0fc4a2e24c78ed1cf3:create

create or replace editionable trigger halodb.trg_gom_schedule_insert_update_special before
    insert or update on halodb.gom_schedule
    for each row
begin
    :new.gom_schedule_updated := current_timestamp;
    :new.gom_schedule_user := v('APP_USER');
    if inserting then
        :new.gom_schedule_created := current_timestamp;
    end if;
end;
/

alter trigger halodb.trg_gom_schedule_insert_update_special enable;

