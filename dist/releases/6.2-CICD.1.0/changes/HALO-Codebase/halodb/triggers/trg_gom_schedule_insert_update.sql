-- liquibase formatted sql
-- changeset HALODB:1764329819037 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_schedule_insert_update.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_schedule_insert_update.sql:null:00270835a9177d4bde97f67141ba7beee2843dc9:create

create or replace editionable trigger halodb.trg_gom_schedule_insert_update before
    insert or update on halodb.gom_schedule
    for each row
begin
    if inserting then
        :new.gom_schedule_updated := current_date;
        :new.gom_schedule_user := v('APP_USER');
        :new.gom_schedule_created := current_date;
    elsif updating then
        :new.gom_schedule_updated := current_date;
        :new.gom_schedule_user := v('APP_USER');
    end if;
end;
/

alter trigger halodb.trg_gom_schedule_insert_update enable;

