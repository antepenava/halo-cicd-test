-- liquibase formatted sql
-- changeset HALODB:1764329823296 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_user_update_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_user_update_special.sql:null:8022df5421bacec39cb0cbfa42968e714e51bd7f:create

create or replace editionable trigger halodb.trg_gom_user_update_special before
    insert or update on halodb.gom_users
    for each row
begin
    :new.user_lastchanged := current_date;
    :new.user_login_id := upper(:new.user_login_id);
end;
/

alter trigger halodb.trg_gom_user_update_special enable;

